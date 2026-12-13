# scripts/verify_usage_gallery.py
# Usage Gallery 覆盖门禁：把「完现 Quasar Usage」变成可度量、可回归的事实，而不是观感。
"""Usage Gallery 覆盖门禁。

四层判据：

1. **事实源零漂移（静态）**：每个 ``demo.json`` 的 ``sections`` 必须与
   ``upstream/cache/usage-2.35.5/<Quasar>.json`` 的 ``usage_sections[*].title``
   节数、顺序、标题逐字一致；QML 页内 ``DemoCard`` 数必须等于节数；
   ``component`` 必须在 API 冻结面 161 类型之内；``entry`` 文件必须存在。
2. **真机实例化（动态）**：逐 demo 独立子进程（坑位 49 隔离），加载统一宿主
   ``examples/gallery/usage_host.qml`` 并切到该页，断言 Loader.item 非空、
   ``sections.length`` / ``cards.length`` / ``componentName`` / 注入的 ``pal``
   全部对得上；Qt 消息流不得有 QML 级错误。window 模式另起真窗口验证。
3. **交互完现取证（T98）**：声明 ``interactive`` 的页须提供
   ``snapshot(idx)``/``exercise(idx)`` 契约；静态逐节查 ``on<Signal>``
   交互锚点，真机逐节断言「操作前 → 操作 → 操作后」状态确实变化。
4. **覆盖率报告（双口径，如实）**：分别输出「实例化覆盖」与「交互完现」，
   不把「有页面 / 有清单」当「完现 Usage」，不用单一 100% 糊弄。

用法::

    python scripts/verify_usage_gallery.py             # 全量
    python scripts/verify_usage_gallery.py --page 3    # 只验第 3 个（子进程模式）
    python scripts/verify_usage_gallery.py --static    # 只跑静态事实源校验
    python examples/gallery_launch.py --verify         # 等价入口
"""
from __future__ import annotations

import argparse
import json
import os
import re
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
EX = ROOT / "examples"
HOST = EX / "gallery" / "usage_host.qml"
SRC = ROOT / "src"

# 只认「页面真的装坏了」的硬错误（沿用 scripts/verify_gallery.py 口径）
BAD_SIGNALS = (
    "is not a type",
    "Cannot assign",
    "Unable to assign",
    "is not defined",
    "Cannot read property",
    "Cannot call method",
    "is not a valid",
    "ReferenceError",
    "TypeError",
    "SyntaxError",
    "Binding loop",
)
# 离线图标集缺失时 Qt Image 自身的资源提示，非 QML / 产品错误；
# 单独归类如实上报，绝不伪装成「零消息」。
RESOURCE_NOISE = ("QML Image:",)


def discover() -> list[dict]:
    """复用统一入口的发现器，保证宿主与门禁看到同一份清单。"""
    if str(EX) not in sys.path:
        sys.path.insert(0, str(EX))
    import gallery_launch as gl

    return gl.discover(EX)


def frozen_types() -> set[str]:
    """API 冻结面事实源：api/nova-api-1.20.0.json 的 161 个公共类型。"""
    api = ROOT / "api" / "nova-api-1.20.0.json"
    data = json.loads(api.read_text(encoding="utf-8"))
    # 键是模块全限定名（如 Nova.Controls.NovaBtn），demo.json 记裸组件名
    return {k.rsplit(".", 1)[-1] for k in data["types"]}


def static_check(items: list[dict]) -> list[str]:
    """静态事实源校验：节清单 / 卡片数 / 冻结面 / 入口文件。"""
    problems: list[str] = []
    types = frozen_types()
    for d in items:
        name = d["name"]
        cache = ROOT / d["usageSource"]
        if not cache.is_file():
            problems.append(f"{name}: Usage 缓存不存在 {d['usageSource']}")
            continue
        upstream = json.loads(cache.read_text(encoding="utf-8"))
        secs = [s["title"] for s in upstream["usage_sections"]]
        if d["sections"] != secs:
            problems.append(
                f"{name}: sections 与 Usage 缓存漂移 "
                f"({len(d['sections'])} vs {len(secs)})"
            )
        qml = EX / d["name"] / d["entry"]
        if not qml.is_file():
            # controls/ 下既有 demo 的兼容路径
            qml = EX / "controls" / d["name"] / d["entry"]
        if not qml.is_file():
            problems.append(f"{name}: 入口文件不存在 ({d['entry']})")
            continue
        text = qml.read_text(encoding="utf-8")
        cards = len(re.findall(r"\bDemoCard\s*\{", text))
        if cards != len(secs):
            problems.append(f"{name}: DemoCard 数 {cards} != Usage 节数 {len(secs)}")
        if d["component"] not in types:
            problems.append(f"{name}: {d['component']} 不在 API 冻结面 161 类型内")
        if d["mode"] not in ("page", "window"):
            problems.append(f"{name}: 未知 mode {d['mode']}")
        # T98：声明 interactive 的页必须真能操作，杜绝「只把 Usage 说明列进卡片」。
        # 判据：页级 snapshot/exercise 契约 + 每节至少一个 on<Signal> 交互锚点。
        if d.get("interactive"):
            if "function snapshot(" not in text or "function exercise(" not in text:
                problems.append(f"{name}: 声明 interactive 但缺 snapshot/exercise 取证契约")
            n = d["sectionCount"]
            anchors = len(re.findall(r"\bon[A-Z]\w*\s*:", text))
            if anchors < n:
                problems.append(
                    f"{name}: 交互锚点 {anchors} < 节数 {n} "
                    f"（疑似只有说明文字，未复现示例）"
                )
    return problems


def qeval(win, expr: str):
    from PySide6.QtQml import QQmlExpression, qmlContext

    e = QQmlExpression(qmlContext(win), win, expr)
    value, undefined = e.evaluate()
    if e.hasError():
        raise RuntimeError(f"QQmlExpression 失败: {expr} -> {e.error().toString()}")
    return None if undefined else value


def child(index: int) -> int:
    """子进程：真机实例化第 index 个 demo 页并取证。"""
    os.environ["QT_QPA_PLATFORM"] = "offscreen"
    os.environ.setdefault("QT_QPA_FONTDIR", "C:/Windows/Fonts")
    if str(SRC) not in sys.path:
        sys.path.insert(0, str(SRC))
    if str(EX) not in sys.path:
        sys.path.insert(0, str(EX))

    from PySide6.QtCore import QObject, qInstallMessageHandler
    from PySide6.QtGui import QGuiApplication
    from PySide6.QtQml import QQmlApplicationEngine
    from pyside_orbit import init_orbit

    items = discover()
    if index >= len(items):
        print(json.dumps({"ok": False, "why": "索引越界"}, ensure_ascii=False))
        return 1
    d = items[index]
    logs: list[str] = []
    qInstallMessageHandler(lambda mode, ctx, msg: logs.append(str(msg)))

    app = QGuiApplication([])
    engine = QQmlApplicationEngine()
    held: list = [engine]  # 坑位 77：强引用防 GC
    init_orbit(engine)
    engine.rootContext().setContextProperty(
        "demoCatalogJson", json.dumps(items, ensure_ascii=False)
    )
    engine.rootContext().setContextProperty("initialDemo", d["name"])
    icons = ROOT / "icons"
    if (icons / "mdi").is_dir():
        engine.rootContext().setContextProperty("novaIconLocalRoot", icons.as_uri())
    engine.load(str(HOST))
    roots = engine.rootObjects()
    held.extend(roots)
    if not roots:
        print(json.dumps({"ok": False, "why": "宿主无根对象"}, ensure_ascii=False))
        return 1
    win = roots[0]
    loader = win.findChild(QObject, "demoLoader")
    nav = win.findChild(QObject, "demoNav")
    if loader is None or nav is None:
        print(json.dumps({"ok": False, "why": "demoLoader / demoNav 未找到"}, ensure_ascii=False))
        return 1
    for _ in range(40):
        app.processEvents()

    noise = [m for m in logs if any(s in m for s in RESOURCE_NOISE)]
    errs = [m for m in logs if any(s in m for s in BAD_SIGNALS)]
    why = ""
    ok = True
    exercised = 0

    if d["mode"] == "page":
        item = loader.property("item")
        held.append(item)
        if item is None:
            ok, why = False, "Loader.item 为空（Usage 页未实例化）"
        else:
            checks = {
                "sections": qeval(item, "sections.length") == d["sectionCount"],
                "cards": qeval(item, "cards.length") == d["sectionCount"],
                "component": qeval(item, "componentName") == d["component"],
                "pal": item.property("pal") is not None,
            }
            bad = [k for k, v in checks.items() if not v]
            if bad:
                ok, why = False, "页契约不符: " + ",".join(bad)
            # T98 交互取证：逐节「操作前 → 操作 → 操作后」必须有可观测变化。
            if d.get("interactive") and ok:
                for i in range(1, d["sectionCount"] + 1):
                    try:
                        before = qeval(item, f"snapshot({i})")
                        qeval(item, f"exercise({i})")
                        for _ in range(8):
                            app.processEvents()
                        after = qeval(item, f"snapshot({i})")
                        if (before is not None and after is not None
                                and str(before) != str(after)):
                            exercised += 1
                    except RuntimeError:
                        pass
                if exercised < d["sectionCount"]:
                    total = d["sectionCount"]
                    ok = False
                    why = f"交互取证 {exercised}/{total} 节无状态变化"
    else:
        # window 模式：--demo 落到该页时宿主 Component.onCompleted 自动调用
        # openStandalone（Qt.createComponent → createObject → show）打开真窗口。
        # 动态窗口不进 engine.rootObjects()，用宿主持有的 standaloneWindows 取证（坑位 77）。
        for _ in range(40):
            app.processEvents()
        count = qeval(win, "host.standaloneWindows.length")
        visible = qeval(win, "host.standaloneWindows.length > 0 && host.standaloneWindows[0].visible")
        if count < 1 or not visible:
            ok, why = False, "window 模式动态窗口未创建成功或未显示"

    if errs:
        ok, why = False, errs[0].splitlines()[0][:220]
    print(json.dumps({
        "ok": ok, "name": d["name"], "why": why,
        "sections": d["sectionCount"], "mode": d["mode"],
        "messages": len(logs), "noise": len(noise),
        "exercised": exercised, "interactive": bool(d.get("interactive")),
    }, ensure_ascii=False))
    return 0 if ok else 1


def main(argv: list[str]) -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--page", type=int, default=None, help="子进程模式：只验第 N 个 demo")
    ap.add_argument("--static", action="store_true", help="只跑静态事实源校验")
    args = ap.parse_args(argv)

    if args.page is not None:
        return child(args.page)

    items = discover()
    print(f"Usage Gallery 覆盖门禁 · 发现 {len(items)} 个 demo / "
          f"{sum(d['sectionCount'] for d in items)} 节 Quasar Usage")

    problems = static_check(items)
    print("\n== ① 事实源零漂移（静态） ==")
    if problems:
        for p in problems:
            print("  FAIL", p)
    else:
        print("  PASS · sections 逐字对齐 Usage 缓存 / DemoCard 数相等 / "
              "component 在冻结面内 / entry 齐备")

    if args.static:
        return 0 if not problems else 1

    print("\n== ② 真机实例化（逐 demo 独立子进程 · 坑位 49 隔离） ==")
    env = dict(os.environ, PYTHONPATH=str(SRC), QT_QPA_PLATFORM="offscreen")
    bad, total_noise, total_exercised = 0, 0, 0
    for i, d in enumerate(items):
        proc = subprocess.run(
            [sys.executable, str(Path(__file__).resolve()), "--page", str(i)],
            check=False, capture_output=True, text=True, env=env, timeout=240,
        )
        line = next((ln for ln in reversed(proc.stdout.splitlines()) if ln.startswith("{")), "")
        try:
            res = json.loads(line)
        except json.JSONDecodeError:
            res = {"ok": False, "why": f"子进程无结果 rc={proc.returncode} "
                                       f"{proc.stderr.strip().splitlines()[-1:]}"}
        if not res.get("ok"):
            bad += 1
        total_noise += res.get("noise", 0)
        total_exercised += res.get("exercised", 0)
        print(f"  [{i + 1:02d}/{len(items)}] {'PASS' if res.get('ok') else 'FAIL'}  "
              f"{d['name']:<26} {d['sectionCount']:>2} 节 · {d['mode']:<6} "
              f"{res.get('why', '')}")

    types = frozen_types()
    covered = {d["component"] for d in items}
    total_secs = sum(d["sectionCount"] for d in items)
    inter = [d for d in items if d.get("interactive")]
    inter_secs = sum(d["sectionCount"] for d in inter)
    print("\n== ③ 覆盖率报告（如实：实例化覆盖 != Usage 交互完现） ==")
    print(f"  实例化覆盖（低层）    : {len(items)} / {len(types)} 页可加载 "
          f"（{len(covered)} 组件 / {total_secs} 节有页面）")
    print(f"  交互完现 demo         : {len(inter)} / {len(items)} "
          f"({len(inter) / max(1, len(items)) * 100:.1f}%)")
    print(f"  交互完现声明节        : {inter_secs} 节"
          f"（真机取证通过 {total_exercised} 节）")
    print(f"  交互完现节（真机取证）: {total_exercised} / {total_secs} "
          f"({total_exercised / max(1, total_secs) * 100:.1f}%)")
    baseline = [d for d in items if d.get("tier") == "generated-baseline"]
    harnessed = [d for d in baseline if d.get("interactive")]
    other = len(items) - len(inter)
    print(f"  生成说明基线页        : {len(baseline)} 个 —— "
          f"A 路 harness 接管逐节取证 {len(harnessed)} 个（状态镜像，非视觉复刻）")
    print(f"  未取证页              : {other} 个 —— 未按 T98 契约取证、不计入完现")
    print(f"  覆盖冻结面组件        : {len(covered)} / {len(types)} "
          f"({len(covered) / len(types) * 100:.1f}%)")
    print(f"  Qt 资源噪声（如实）   : {total_noise} 条（离线图标集缺失，非 QML 错误）")
    print(f"  真机失败页            : {bad}")

    ok = not problems and bad == 0
    print("\n结论：", "PASS" if ok else "FAIL")
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
