# scripts/refactor_usage_harness.py
# A 路「脚手架上收」全量铺开转换器（12-12）。
"""把符合「三件套」规范的 interactive 手写页上收到 _kit/DemoHarness.qml。

规范页定义（逐条硬校验，不满足即跳过、绝不猜）：
  - ``QtObject { id: st; property int c<N>: 0; property int hits: 0 }``，无其它属性；
  - ``function s<N>() { st.c<N>=(st.c<N>+1)%<m>; <副作用> }``，每节一个；
  - ``function snapshot(idx) { switch ... case N: return <表达式> ... }``；
  - ``function exercise(idx) { switch ... case N: sN(); break ... }``；
  - 页内 ``st.<成员>`` 只出现 ``cN`` / ``hits``。

转换（语义等价、门禁契约不变）：
  - ``QtObject`` 状态模型 → ``DemoHarness { id: st; count; steps }``；
  - 删 ``sN()``，副作用上收为 ``st.effects`` 回调（``step`` 切档后执行）；
  - 双 switch → 页级两行转发 + ``st.probes`` 的 ``get`` 回调；
  - ``st.cN`` → ``st.at(N)``、``st.hits++`` → ``st.hit()``、
    ``<root>.sN()`` → ``<root>.exercise(N)``（演练按钮与门禁同路径）。

异构页（自定义状态属性 / dN() / 非规范 exercise）保持原样，脚本如实列出。

用法::

    python scripts/refactor_usage_harness.py            # 预览（不写盘）
    python scripts/refactor_usage_harness.py --apply    # 落盘
    python scripts/refactor_usage_harness.py --check    # 已接入页统计

生成物禁手改；重新铺开先跑 --apply 再跑全量门禁。
"""
from __future__ import annotations

import argparse
import json
import pathlib
import re
import sys

ROOT = pathlib.Path(__file__).resolve().parents[1]
EX = ROOT / "examples"
if str(EX) not in sys.path:
    sys.path.insert(0, str(EX))
import gallery_launch as gl  # noqa: E402

ST_OBJ = re.compile(r"QtObject\s*\{\s*id:\s*st", re.S)
FN_S = re.compile(r"function\s+(s\d+)\(\)\s*\{", re.S)
PURE = re.compile(r"^\s*st\.c(\d+)\s*=\s*\(st\.c\d+\s*\+\s*1\)\s*%\s*(\d+)\s*;?")
CASES = re.compile(r"case\s+(\d+)\s*:(.*?)(?=case\s+\d+\s*:|default\s*:|\Z)", re.S)


def write(path: pathlib.Path, text: str) -> None:
    """统一 CRLF 落盘（项目账本/生成物换行铁律）。"""
    with path.open("w", encoding="utf-8", newline="") as fh:
        fh.write(text.replace("\r\n", "\n").replace("\n", "\r\n"))


def path_of(i: dict) -> pathlib.Path:
    p = EX / i["name"] / i["entry"]
    if p.is_file():
        return p
    u = re.sub(r"^file:", "", i["url"]).lstrip("/")
    q = ROOT / u
    return q if q.is_file() else EX / "controls" / i["name"] / i["entry"]


def block(text: str, start: int) -> tuple[str, int, int]:
    """从 start 起找第一个 '{'，返回 (括号内文本, 左括号下标, 右括号下标+1)。"""
    i = text.find("{", start)
    depth, j = 0, i
    while j < len(text):
        if text[j] == "{":
            depth += 1
        elif text[j] == "}":
            depth -= 1
            if depth == 0:
                return text[i + 1:j], i, j + 1
        j += 1
    raise ValueError("括号不配对")


def cases_of(body: str) -> dict[int, str]:
    out = {}
    for n, raw in CASES.findall(body):
        # switch 的收尾 '}' 会落在最后一个 case 上
        out[int(n)] = re.sub(r"\}\s*$", "", raw).strip()
    return out


def rewrite_refs(s: str, root: str, assign: bool = False) -> str:
    """把旧状态模型引用改成 harness API。

    assign=True 时额外处理页内信号处理器对 st.cN 的直接写入（++ / -- / =），
    否则会被改写成非左值表达式（editor_demo / uploader_demo 坑位）。
    """
    if assign:
        s = re.sub(r"\bst\.c(\d+)\s*\+\+",
                   lambda m: f"st.bump({int(m.group(1))})", s)
        s = re.sub(r"\bst\.c(\d+)\s*--",
                   lambda m: f"st.bump({int(m.group(1))}, -1)", s)
        s = re.sub(r"\bst\.c(\d+)\s*=(?!=)\s*([^;}\n]*)",
                   lambda m: "st.setLevel(" + str(int(m.group(1)))
                   + ", " + rewrite_refs(m.group(2), root).strip() + ")", s)
    s = re.sub(r"\bst\.hits\s*\+\+", "st.hit()", s)
    s = re.sub(r"\bst\.c(\d+)\b", lambda m: f"st.at({int(m.group(1))})", s)
    s = re.sub(r"\b" + re.escape(root) + r"\.s(\d+)\(\)",
               lambda m: f"{root}.exercise({int(m.group(1))})", s)
    return s


def convert(text: str, n_sections: int) -> tuple[str, str]:
    """返回 (新文本, 说明)；不可转换时抛 ValueError。"""
    code = "\n".join(ln for ln in text.splitlines() if not ln.lstrip().startswith("//"))
    rm = re.search(r"Item\s*\{\s*id:\s*(\w+)", code)
    root = rm.group(1) if rm else "demoRoot"

    # ① 状态模型
    m = ST_OBJ.search(text)
    if not m:
        raise ValueError("无 QtObject st")
    sb, ss, se = block(text, m.start())
    props = re.findall(r"property\s+(\w+)\s+([A-Za-z_]\w*)\s*:\s*([^;\n]*)", sb)
    extra = [(pn, pv.strip()) for pt, pn, pv in props
             if not re.fullmatch(r"c\d+", pn) and pn != "hits"]
    if extra:
        raise ValueError("自定义状态属性 " + ",".join(p for p, _ in extra[:4]))
    nonzero = [(pn, pv.strip()) for pt, pn, pv in props
               if re.fullmatch(r"c\d+", pn) and pv.strip() not in ("0", "")]
    if nonzero:
        raise ValueError("cN 初值非 0 " + ",".join(p for p, _ in nonzero[:4]))
    refs = set(re.findall(r"\bst\.([A-Za-z_]\w*)", code))
    weird = sorted(r for r in refs if not re.fullmatch(r"c\d+", r) and r != "hits")
    if weird:
        raise ValueError("异构 st 引用 " + ",".join(weird[:4]))

    # ② sN 函数 → steps / effects
    fns: list[tuple[int, str, int, int]] = []
    for fm in FN_S.finditer(text):
        fb, fs, fe = block(text, fm.start())
        pm = PURE.match(fb)
        if not pm:
            raise ValueError(f"{fm.group(1)} 非标准切档式")
        idx, mod = int(pm.group(1)), int(pm.group(2))
        # 副作用 = 去掉头部切档语句后的剩余正文
        side = fb[pm.end():].strip()
        fns.append((idx, side, fs, fe))
        # 左括号前可能还有同行前缀（无），函数整体区间 = 从函数名起始到 fe
    if not fns:
        raise ValueError("无 sN 函数")
    steps = [2] * n_sections
    sides: dict[int, str] = {}
    # 按函数体取模数
    modmap: dict[int, int] = {}
    for fm in FN_S.finditer(text):
        fb, _fs, _fe = block(text, fm.start())
        pm = PURE.match(fb)
        if pm:
            modmap[int(pm.group(1))] = int(pm.group(2))
    for idx in range(1, n_sections + 1):
        steps[idx - 1] = modmap.get(idx, 2)
    for idx, side, _fs, _fe in fns:
        sides[idx] = side
    if any(k not in sides for k in range(1, n_sections + 1)):
        missing = [k for k in range(1, n_sections + 1) if k not in sides]
        raise ValueError("缺 sN " + ",".join(map(str, missing[:6])))

    # ③ snapshot / exercise switch
    ms = re.search(r"function\s+snapshot\(idx\)\s*\{", text)
    me = re.search(r"function\s+exercise\(idx\)\s*\{", text)
    if not ms or not me:
        raise ValueError("缺 snapshot/exercise")
    sn_body, _a, sn_end = block(text, ms.start())
    ex_body, _b, ex_end = block(text, me.start())
    sc = cases_of(sn_body)
    ec = cases_of(ex_body)
    if len(sc) != n_sections or len(ec) != n_sections:
        raise ValueError(f"case 数 {len(sc)}/{len(ec)} != {n_sections}")
    for k in range(1, n_sections + 1):
        if k not in sc or k not in ec:
            raise ValueError(f"缺 case {k}")
        if not sc[k].startswith("return "):
            raise ValueError(f"snapshot case {k} 非 return")
        if not re.fullmatch(r"(?:" + re.escape(root) + r"\.)?s" + str(k) + r"\(\);?\s*break;?", ec[k]):
            raise ValueError(f"exercise case {k} 非规范: {ec[k][:60]}")

    probes = []
    effects = []
    for k in range(1, n_sections + 1):
        expr = rewrite_refs(sc[k][len("return "):].strip().rstrip(";"), root)
        probes.append("{ get: function() { return " + expr + " } }")
        side = rewrite_refs(sides[k].strip(), root)
        effects.append("function() { " + side + " }" if side else "null")

    # ④ 文本改写（按位置从后往前替换，避免下标漂移）
    edits: list[tuple[int, int, str]] = []

    def rep(s: int, e: int, new: str) -> None:
        edits.append((s, e, new))

    st_decl = ("DemoHarness {\n"
               "        id: st\n"
               f"        count: {n_sections}\n"
               "        steps: [" + ", ".join(map(str, steps)) + "]\n"
               "    }")
    rep(ss - len("QtObject "), se, st_decl)
    # 删 sN 定义（含其所在行尾换行）
    for fm in FN_S.finditer(text):
        _fb, fs, fe = block(text, fm.start())
        s = text.rfind("\n", 0, fm.start()) + 1
        e = fe
        if e < len(text) and text[e] in "\r\n":
            e += 1
            if text[e - 1] == "\r" and e < len(text) and text[e] == "\n":
                e += 1
        rep(s, e, "")
    rep(ms.start(), sn_end, "function snapshot(idx) { return st.snap(idx) }")
    rep(me.start(), ex_end, "function exercise(idx) { st.step(idx) }")

    # 去掉重复的编辑区间（sN 与 switch 不重叠）
    for s, e, new in sorted(edits, key=lambda x: x[0], reverse=True):
        text = text[:s] + new + text[e:]

    # ⑤ 全局引用改写（含信号处理器内的直接写档位）
    text = rewrite_refs(text, root, assign=True)

    # ⑥ Component.onCompleted 注入两张表
    probes_lit = "[\n            " + ",\n            ".join(probes) + "\n        ]"
    effects_lit = "[\n            " + ",\n            ".join(effects) + "\n        ]"
    inj = "\n        st.probes = " + probes_lit
    if any(e != "null" for e in effects):
        inj += "\n        st.effects = " + effects_lit
    m = re.search(r"Component\.onCompleted\s*:\s*\{", text)
    if m:
        _cb, _cs, ce = block(text, m.start())
        text = text[:ce - 1] + inj + "\n    " + text[ce - 1:]
    else:
        m2 = re.search(r"Component\.onCompleted\s*:\s*([^\n]*)", text)
        if not m2:
            raise ValueError("无 Component.onCompleted")
        body = m2.group(1).strip()
        text = (text[:m2.start()]
                + "Component.onCompleted: {\n        " + body + inj + "\n    }"
                + text[m2.end():])

    # ⑦ 清理已失效的三件套注释，换成 harness 说明
    lines = text.splitlines()
    cleaned: list[str] = []
    for ln in lines:
        s = ln.strip()
        if s.startswith("// ── 交互状态模型"):
            cleaned.append("    // ── 逐节取证脚手架（共享 kit · 数据驱动）──")
        elif s.startswith("// ── 逐节真实交互函数") or s.startswith("// ── 门禁取证钩子"):
            continue
        else:
            cleaned.append(ln)
    text = "\n".join(cleaned) + ("\n" if text.endswith("\n") else "")
    text = re.sub(r"\n{3,}", "\n\n", text)

    # ⑧ 顶部注释标注铺开
    first_nl = text.find("\n")
    text = (text[:first_nl + 1]
            + "// A 路铺开：状态机/切档/双 switch 上收 _kit/DemoHarness.qml（语义与门禁契约不变）。\n"
            + text[first_nl + 1:])
    return text, f"count={n_sections} steps={steps}"


def main(argv: list[str] | None = None) -> int:
    ap = argparse.ArgumentParser(description="A 路 DemoHarness 全量铺开转换器")
    ap.add_argument("--apply", action="store_true", help="落盘（默认仅预览）")
    ap.add_argument("--check", action="store_true", help="统计已接入 / 未接入页")
    args = ap.parse_args(argv)

    items = [i for i in gl.discover(EX) if i.get("interactive")]
    done, todo, skipped, failed = [], [], [], []
    total_before = total_after = 0
    for i in items:
        p = path_of(i)
        text = p.read_text(encoding="utf-8")
        if "DemoHarness" in text:
            done.append(i["name"])
            continue
        if args.check:
            todo.append(i["name"])
            continue
        try:
            new, why = convert(text, i["sectionCount"])
        except ValueError as exc:
            skipped.append((i["name"], str(exc)))
            continue
        if args.apply:
            try:
                write(p, new)
            except OSError as exc:
                failed.append((i["name"], str(exc)))
                continue
        total_before += len(text.splitlines())
        total_after += len(new.splitlines())
        todo.append(i["name"])

    if args.check:
        print(f"check: {len(done)} 页已接入 harness / {len(todo)} 页未接入")
        return 0
    print(f"{'apply' if args.apply else 'plan'}: 规范页 {len(todo)} / 已接入 {len(done)} "
          f"/ 异构跳过 {len(skipped)} / 写盘失败 {len(failed)}")
    if total_before:
        print(f"  行数 {total_before} → {total_after}（净省 {total_before - total_after}）")
    print("\n=== 异构跳过（如实保留原状态机）===")
    for n, why in skipped:
        print("  ", n, "|", why[:160])
    for n, why in failed:
        print("  FAIL", n, "|", why)
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
