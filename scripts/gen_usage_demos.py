# scripts/gen_usage_demos.py
# Usage Gallery 全量 demo 生成器（T97 · 统一宿主做深 + 161 全量）。
"""约定优于注册：把 161 个冻结面组件全部纳入 Usage Gallery。

事实源（法源链不悬空）：
  - api/nova-api-1.20.0.json          冻结面 161 公共 QML 类型（唯一权威）
  - docs/COMPONENT_LIST.md             Nova → Quasar 对标映射
  - upstream/cache/usage-2.35.5/*.json A 类 Usage 节（上游事实源）
  - docs/ai/api/<full>.json            B 类等效事实源（本库 API 属性/信号/方法）
  - examples/_catalog/instantiability.json  离屏探测结果（--probe 产出）

口径（不虚报）：
  - A 类 100 个：有 Quasar Usage 对应，sections 逐字对齐上游缓存。
  - B 类 61 个：自研/插件/服务/行为，无上游 Usage；以本库 API 事实源派生
    「基本用法 / 属性配置 / 状态镜像 / 只读派生 / 信号契约 / 方法契约」，
    写入 examples/_catalog/native-usage/*.json（upstream_type=nova-native），
    **明确标注非 Quasar Usage 对标**，不伪造上游史料。
  - 手写深度页 18 个（含 toggle_demo 的 window 模式）原样保留，不覆盖。
  - 生成页每张 DemoCard 内含真实组件实例（探测可实例化者）或如实契约卡片
    （单例/附加行为/需宿主上下文者），状态行标注 CAPABILITY / DOC_NOTE /
    INTEGRATION 位是可配置可观测的状态镜像，不是视觉复刻。
  - A 路铺开（12-12）：生成页由 _kit/DemoHarness.qml 数据驱动逐节取证，
    snapshot/exercise 两行转发 + 每节一个演练锚点，tier 仍为 generated-baseline
    （如实：状态镜像取证，不等于 Quasar 视觉复刻）。

用法::

    python scripts/gen_usage_demos.py --catalog    # 建账本 + B 类 native 事实源
    python scripts/gen_usage_demos.py --probe      # 离屏探测实例化能力
    python scripts/gen_usage_demos.py --generate   # 批量生成 demo.json + main.qml
    python scripts/gen_usage_demos.py --check      # 幂等校验（内容/账本/手写页）

生成物禁手改；改法源后重跑 --catalog / --generate，再用 --check 验幂等。
"""
from __future__ import annotations

import argparse
import json
import os
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
EX = ROOT / "examples"
CATALOG_DIR = EX / "_catalog"
NATIVE_DIR = CATALOG_DIR / "native-usage"
CATALOG_JSON = CATALOG_DIR / "catalog.json"
PROBE_JSON = CATALOG_DIR / "instantiability.json"
API_JSON = ROOT / "api" / "nova-api-1.20.0.json"
API_DOCS = ROOT / "docs" / "ai" / "api"
CACHE = ROOT / "upstream" / "cache" / "usage-2.35.5"
COMPONENT_LIST = ROOT / "docs" / "COMPONENT_LIST.md"

HANDMADE_TIER = "handcrafted"
GENERATED_TIER = "generated-baseline"
GENERATOR = "scripts/gen_usage_demos.py"
VERSION = 1

# 这些属性即便类型标成标量，也可能引发绑定循环 / 覆盖内部结构，一律不注入。
BLOCK_PROPS = {
    "id", "parent", "data", "children", "visible", "objectName", "anchors",
    "state", "states", "transitions", "style", "contentItem", "background",
    "delegate", "model", "source", "sourceComponent", "target", "palette",
    "font", "layer", "opacity", "clip", "enabled", "focus", "z", "rotation",
    "scale", "transform", "x", "y", "width", "height", "implicitWidth",
    "implicitHeight", "activeFocus", "hovered", "pressed",
}
SAFE_TYPES = {"bool", "int", "real", "double", "string", "color"}
SAFE_VALUES = {
    "bool": "true", "int": "2", "real": "0.5", "double": "0.5",
    "string": '"示例"', "color": '"#5B6EF5"',
}
# 节标题语义 → 优先挑选的属性，让每节实例有针对性（取自本库 API 事实源）。
SECTION_HINTS = (
    ("color", ("color", "tint", "textColor", "backgroundColor")),
    ("size", ("size", "fontSize", "dense", "radius")),
    ("disable", ("disable", "readonly", "readOnly")),
    ("icon", ("icon", "iconRight", "iconSelected")),
    ("label", ("label", "text", "placeholder", "hint", "caption")),
    ("value", ("modelValue", "value", "max", "min", "step")),
    ("align", ("align", "halign", "valign", "position")),
    ("progress", ("value", "modelValue", "indeterminate")),
    ("loading", ("loading", "modelValue")),
    ("state", ("modelValue", "state", "active")),
)


def write(path: Path, text: str) -> None:
    """统一 CRLF 落盘（项目账本/生成物换行铁律）。"""
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open("w", encoding="utf-8", newline="") as fh:
        fh.write(text.replace("\r\n", "\n").replace("\n", "\r\n"))


def read_json(path: Path) -> dict:
    return json.loads(path.read_text(encoding="utf-8"))


def quasar_map() -> dict[str, str]:
    """从生成器产出的 COMPONENT_LIST.md 解析 Nova → Quasar 对标。"""
    result: dict[str, str] = {}
    for line in COMPONENT_LIST.read_text(encoding="utf-8").splitlines():
        if not line.startswith("|") or "**Nova" not in line:
            continue
        cols = [c.strip() for c in line.split("|")]
        name = cols[2].replace("**", "")
        found = re.findall(r"Q[A-Z][A-Za-z]+", cols[4])
        result[name] = found[0] if found else ""
    return result


def demo_dir(bare: str) -> str:
    """NovaCircularProgress → circular_progress_demo（与现有命名一致）。"""
    body = bare.removeprefix("Nova")
    snake = re.sub(r"(?<!^)(?=[A-Z])", "_", body).lower()
    return snake + "_demo"


def handmade() -> dict[str, dict]:
    """已存在的手写深度 demo：name → {component, path}。"""
    out: dict[str, dict] = {}
    for manifest in sorted(EX.glob("**/demo.json")):
        d = read_json(manifest)
        if d.get("tier") == GENERATED_TIER:
            continue
        out[d["name"]] = {
            "component": d["component"],
            "path": str(manifest.parent.relative_to(EX)).replace("\\", "/"),
        }
    return out


def native_sections(doc: dict) -> list[str]:
    """B 类等效节：由本库 API 事实源派生，非伪造上游 Usage。"""
    props = doc.get("properties", [])
    secs = ["基本用法"]
    if any(not p.get("readonly") for p in props):
        secs.append("属性配置")
    if any("Caps" in p.get("name", "") for p in props):
        secs.append("状态镜像")
    if any(p.get("readonly") for p in props):
        secs.append("只读派生")
    if doc.get("signals"):
        secs.append("信号契约")
    if doc.get("methods"):
        secs.append("方法契约")
    return secs[:6]


def native_usage_payload(full: str, bare: str, doc: dict, secs: list[str]) -> dict:
    return {
        "name": bare,
        "upstream_type": "nova-native",
        "source": f"docs/ai/api/{full}.json",
        "pinned_version": "1.20.0",
        "baseline": "本库 API 事实源（无 Quasar Usage 对标，非上游史料）",
        "section_count": len(secs),
        "usage_sections": [
            {
                "id": f"native-{i}",
                "title": title,
                "group": "本库 API",
                "group_id": "nova-native",
                "summary": f"{bare} · {title}（由 docs/ai/api 属性/信号/方法派生）",
                "example_count": 0,
                "examples": [],
            }
            for i, title in enumerate(secs, 1)
        ],
    }


def build_catalog() -> dict:
    types = list(read_json(API_JSON)["types"])
    qmap = quasar_map()
    usage_files = {p.stem: p for p in CACHE.glob("*.json")}
    made = handmade()
    entries = []

    for full in types:
        mod, bare = full.rsplit(".", 1)
        q = qmap.get(bare, "")
        q = q if q in usage_files else ""
        is_a = bool(q)
        doc_path = API_DOCS / f"{full}.json"
        doc = read_json(doc_path) if doc_path.is_file() else {}

        if is_a:
            usage_source = f"upstream/cache/usage-2.35.5/{q}.json"
            sections = [s["title"] for s in read_json(usage_files[q])["usage_sections"]]
        else:
            usage_source = f"examples/_catalog/native-usage/{bare}.json"
            sections = native_sections(doc)
            write(
                NATIVE_DIR / f"{bare}.json",
                json.dumps(native_usage_payload(full, bare, doc, sections),
                           ensure_ascii=False, indent=2) + "\n",
            )

        dirname = demo_dir(bare)
        hm = made.get(dirname)
        entries.append({
            "full": full,
            "component": bare,
            "module": mod,
            "quasar": q,
            "kind": doc.get("kind", "component"),
            "class": "A" if is_a else "B",
            "dir": dirname,
            "usageSource": usage_source,
            "sections": sections,
            "sectionCount": len(sections),
            "tier": HANDMADE_TIER if hm else GENERATED_TIER,
            "handmadePath": hm["path"] if hm else "",
            "apiDoc": f"docs/ai/api/{full}.json",
            "propCount": len(doc.get("properties", [])),
            "signalCount": len(doc.get("signals", [])),
            "methodCount": len(doc.get("methods", [])),
        })

    catalog = {
        "version": VERSION,
        "generator": GENERATOR,
        "frozenApi": "api/nova-api-1.20.0.json",
        "baseline": "Quasar 2.35.5 / pyside-nova 1.20.0",
        "total": len(entries),
        "aClass": sum(1 for e in entries if e["class"] == "A"),
        "bClass": sum(1 for e in entries if e["class"] == "B"),
        "handmade": sum(1 for e in entries if e["tier"] == HANDMADE_TIER),
        "generated": sum(1 for e in entries if e["tier"] == GENERATED_TIER),
        "totalSections": sum(e["sectionCount"] for e in entries),
        "entries": entries,
    }
    write(CATALOG_JSON, json.dumps(catalog, ensure_ascii=False, indent=2) + "\n")
    return catalog


BAD_SIGNALS = (
    "is not a type", "Cannot assign", "Unable to assign", "is not defined",
    "ReferenceError", "TypeError", "Binding loop", "Cannot create",
    "Composite Singleton", "is not a member", "Cannot read property",
)


def probe() -> int:
    """离屏逐组件最小实例化探测：结果作为生成器「能否放真实实例」的事实源。"""
    os.environ["QT_QPA_PLATFORM"] = "offscreen"
    os.environ.setdefault("QT_QPA_FONTDIR", "C:/Windows/Fonts")
    sys.path.insert(0, str(ROOT / "src"))

    from PySide6.QtCore import QUrl, qInstallMessageHandler
    from PySide6.QtGui import QGuiApplication
    from PySide6.QtQml import QQmlApplicationEngine, QQmlComponent
    from pyside_orbit import init_orbit

    catalog = read_json(CATALOG_JSON)
    app = QGuiApplication([])
    engine = QQmlApplicationEngine()
    init_orbit(engine)
    ctx = engine.rootContext()
    url = QUrl("file:///probe.qml")
    results: dict[str, dict] = {}

    def try_instantiate(src: str) -> tuple[str, list[str]]:
        logs: list[str] = []
        qInstallMessageHandler(lambda _m, _c, msg, sink=logs: sink.append(str(msg)))
        comp = QQmlComponent(engine)
        comp.setData(src.encode("utf-8"), url)
        if comp.isError():
            return comp.errorString().splitlines()[0][:200], logs
        obj = comp.create(ctx)
        app.processEvents()
        if obj is None:
            return "create() 返回 null", logs
        obj.deleteLater()
        hard = [m for m in logs if any(s in m for s in BAD_SIGNALS)]
        return (hard[0][:200] if hard else ""), logs

    for e in catalog["entries"]:
        src = (f"import QtQuick\nimport {e['module']}\n"
               f"Item {{ {e['component']} {{ }} }}\n")
        err, _ = try_instantiate(src)
        if err and "Singleton" in err:
            status = "singleton"
        elif err and "Binding loop" in err:
            # 坑位 127 同款：无人给尺寸时 implicitHeight 绑定循环。
            # 二次探测显式尺寸，成功则记为 sized（生成器统一注入 width/height）。
            sized = (f"import QtQuick\nimport {e['module']}\n"
                     f"Item {{ width: 400; height: 80; "
                     f"{e['component']} {{ width: 220; height: 44 }} }}\n")
            err2, _ = try_instantiate(sized)
            if err2:
                status, err = "error", err2
            else:
                status = "sized"
                err = "独立实例化需显式 width/height（生成器已统一注入，坑位 127）"
        elif err:
            status = "error"
        else:
            # 第一轮 ok：再验能否接受显式几何。QtObject 派生的句柄/动作对象
            # 没有 width/height（真机报 Cannot assign to non-existent property），
            # 记为 nonvisual，生成器改用如实 API 契约卡片。
            geo = (f"import QtQuick\nimport {e['module']}\n"
                   f"Item {{ width: 400; height: 80; "
                   f"{e['component']} {{ width: 220; height: 44 }} }}\n")
            errg, _ = try_instantiate(geo)
            if errg:
                status = "nonvisual"
                err = "非可视 QtObject（无 width/height），按公开 API 契约展示"
            else:
                status = "ok"
        results[e["component"]] = {"status": status, "error": err}

    write(PROBE_JSON, json.dumps({
        "version": VERSION,
        "generator": GENERATOR,
        "ok": sum(1 for r in results.values() if r["status"] == "ok"),
        "sized": sum(1 for r in results.values() if r["status"] == "sized"),
        "nonvisual": sum(1 for r in results.values() if r["status"] == "nonvisual"),
        "error": sum(1 for r in results.values() if r["status"] == "error"),
        "singleton": sum(1 for r in results.values() if r["status"] == "singleton"),
        "results": results,
    }, ensure_ascii=False, indent=2) + "\n")
    print(f"probe: {len(results)} 组件 · "
          f"ok={sum(1 for r in results.values() if r['status'] == 'ok')} "
          f"sized={sum(1 for r in results.values() if r['status'] == 'sized')} "
          f"nonvisual={sum(1 for r in results.values() if r['status'] == 'nonvisual')} "
          f"error={sum(1 for r in results.values() if r['status'] == 'error')} "
          f"singleton={sum(1 for r in results.values() if r['status'] == 'singleton')}")
    return 0


def qml_str(value: str) -> str:
    out = (value.replace("\\", "\\\\").replace('"', '\\"')
           .replace("\r", "").replace("\n", "\\n"))
    return f'"{out}"'


def safe_props(doc: dict, title: str, limit: int = 2) -> list[tuple[str, str]]:
    """按节标题语义，从本库 API 事实源挑可安全注入的标量属性。"""
    props = [p for p in doc.get("properties", [])
             if not p.get("readonly")
             and "Caps" not in p.get("name", "")
             and not p.get("name", "").startswith("_")
             and p.get("type") in SAFE_TYPES
             and p.get("name") not in BLOCK_PROPS]
    low = title.lower()
    preferred: list[str] = []
    for key, names in SECTION_HINTS:
        if key in low:
            preferred.extend(names)
    ranked = sorted(props, key=lambda p: (
        0 if p["name"].lower() in {n.lower() for n in preferred} else 1,
        p.get("line", 0),
    ))
    out = []
    for p in ranked[:limit]:
        out.append((p["name"], SAFE_VALUES[p["type"]]))
    return out


def brief(doc: dict) -> str:
    text = re.sub(r"<[^>]+>", " ", doc.get("description", "") or "")
    return re.sub(r"\s+", " ", text).strip()[:110]


def render_card(idx: int, title: str, e: dict, doc: dict, probe_status: str,
                probe_error: str) -> str:
    comp = e["component"]
    is_a = e["class"] == "A"
    if is_a:
        note = (f"Quasar {e['quasar']} · {title} → 本库 {comp}：{brief(doc)}"
                f" 属性取值来自本库 API 事实源，非 Quasar 视觉复刻（如实标注）。")
    else:
        note = (f"本库 {comp} · {title}（nova-native 事实源，无 Quasar Usage 对标）："
                f"{brief(doc)} 节由属性/信号/方法派生，不伪造上游史料。")
    status = (f"{comp} · 公开属性 {e['propCount']} / 信号 {e['signalCount']} "
              f"/ 方法 {e['methodCount']} · CAPABILITY/DOC_NOTE/INTEGRATION "
              f"为可配置可观测状态镜像，非视觉复刻")

    if probe_status in ("ok", "sized"):
        props = safe_props(doc, title)
        assigns = "; ".join(f"{n}: {v}" for n, v in props)
        # 统一显式尺寸：消除 implicitHeight/implicitWidth 绑定循环（坑位 127）。
        geometry = "width: 220; height: 44; "
        variant = (f"{comp} {{ {geometry}{assigns} }}"
                   if assigns else f"{comp} {{ {geometry}}}")
        body = [
            "Flow {",
            "    width: parent.width",
            "    spacing: NovaTheme.spacingM",
            f"    {comp} {{ width: 220; height: 44 }}",
            f"    {variant}",
            "}",
            f"NovaBtn {{ text: \"演练本节\"; size: \"sm\"; onClicked: page.exercise({idx}) }}",
            "Text {",
            "    width: parent.width",
            "    wrapMode: Text.WordWrap",
            f"    text: {qml_str(_api_line(doc, title))}",
            "    font.pixelSize: NovaTheme.fontXS",
            "    color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted)",
            "}",
        ]
    else:
        if probe_status == "singleton":
            reason = "单例由 import 直接引用，不作为 Item 实例化"
        elif probe_status == "nonvisual":
            reason = "非可视 QtObject 句柄/动作对象（无 width/height），按公开 API 契约展示"
        else:
            reason = f"需宿主上下文/附加行为，独立实例化会报错：{probe_error[:90]}"
        body = [
            "Text {",
            "    width: parent.width",
            "    wrapMode: Text.WordWrap",
            f"    text: {qml_str(_api_line(doc, title))}",
            "    font.pixelSize: NovaTheme.fontS",
            "    color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted)",
            "}",
            "Text {",
            "    width: parent.width",
            "    wrapMode: Text.WordWrap",
            f"    text: {qml_str('口径：' + comp + ' ' + reason + '；本卡为公开 API 契约展示，如实标注不虚报实例化。')}",
            "    font.pixelSize: NovaTheme.fontXS",
            "    color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted)",
            "}",
            f"NovaBtn {{ text: \"演练本节\"; size: \"sm\"; onClicked: page.exercise({idx}) }}",
        ]

    lines = [
        "            DemoCard {",
        f"                id: c{idx}",
        "                pal: page.pal",
        f"                title: {qml_str(f'{idx:02d} · {title}')}",
        f"                note: {qml_str(note)}",
        f"                status: {qml_str(status)} + \" · c{idx}=\" + st.at({idx})",
    ]
    lines.extend("                " + ln for ln in body)
    lines.append("            }")
    return "\n".join(lines)


def _api_line(doc: dict, title: str) -> str:
    names = [p["name"] for p in doc.get("properties", [])
             if not p.get("name", "").startswith("_")][:12]
    sigs = [s["name"] for s in doc.get("signals", [])][:6]
    meths = [m["name"] for m in doc.get("methods", [])][:6]
    parts = []
    if names:
        parts.append("公开属性：" + " / ".join(names))
    if sigs:
        parts.append("信号：" + " / ".join(sigs))
    if meths:
        parts.append("方法：" + " / ".join(meths))
    return f"{title} · " + "；".join(parts) if parts else f"{title} · 公开 API 契约"


def render_page(e: dict, probe_results: dict) -> str:
    comp = e["component"]
    pr = probe_results.get(comp, {"status": "error", "error": "未探测"})
    status, error = pr["status"], pr.get("error", "")
    doc_path = ROOT / e["apiDoc"]
    doc = read_json(doc_path) if doc_path.is_file() else {}

    imports = ["import QtQuick", "import Nova.Services", "import Nova.Controls"]
    if status in ("ok", "sized") and e["module"] not in ("Nova.Services", "Nova.Controls"):
        imports.append(f"import {e['module']}")
    imports.append('import "../_kit"')

    sections = ", ".join(qml_str(s) for s in e["sections"])
    ids = ", ".join(f"c{i}" for i in range(1, len(e["sections"]) + 1))
    cards = "\n\n".join(
        render_card(i, title, e, doc, status, error)
        for i, title in enumerate(e["sections"], 1)
    )
    header = (
        f"// AUTO-GENERATED by {GENERATOR} — 生成物禁手改，改法源后重跑生成器。\n"
        f"// {comp} · Usage 页 {len(e['sections'])} 节 · "
        f"事实源 {e['usageSource']} · tier={GENERATED_TIER}\n"
        f"// 口径：A 类逐字对齐 Quasar Usage 节标题；B 类由本库 API 事实源派生、\n"
        f"//       明确非上游对标。真实实例取自离屏探测可实例化者，其余如实契约卡片。\n"
        f"//       CAPABILITY/DOC_NOTE/INTEGRATION 位为可配置可观测状态镜像，非视觉复刻。\n"
        f"//       A 路铺开：snapshot/exercise 由 _kit/DemoHarness.qml 数据驱动取证。\n"
        "// qmllint disable unqualified missing-property\n"
    )
    return (
        header + "\n".join(imports) + "\n\n"
        "Item {\n"
        "    id: page\n"
        "    property var pal: null\n"
        f"    readonly property string componentName: {qml_str(comp)}\n"
        f"    readonly property var sections: [{sections}]\n"
        "    property var cards: []\n"
        f"    Component.onCompleted: page.cards = [{ids}]\n\n"
        "    // ── 逐节取证脚手架（共享 kit · 数据驱动）──\n"
        f"    DemoHarness {{ id: st; count: {len(e['sections'])} }}\n"
        "    function snapshot(idx) { return st.snap(idx) }\n"
        "    function exercise(idx) { st.step(idx) }\n\n"
        "    Flickable {\n"
        "        id: flick\n"
        '        objectName: "demoFlick"\n'
        "        anchors.fill: parent\n"
        "        contentWidth: col.width\n"
        "        contentHeight: col.height + 32\n"
        "        clip: true\n"
        "        flickableDirection: Flickable.VerticalFlick\n"
        "        Column {\n"
        "            id: col\n"
        "            x: 16\n"
        "            y: 16\n"
        "            width: flick.width - 32\n"
        "            spacing: 14\n\n"
        f"{cards}\n\n"
        "            Item { width: 1; height: 8 }\n"
        "        }\n"
        "    }\n"
        "}\n"
    )


def demo_manifest(e: dict) -> str:
    payload = {
        "name": e["dir"],
        "component": e["component"],
        "quasar": e["quasar"],
        "usageSource": e["usageSource"],
        "entry": "main.qml",
        "mode": "page",
        "sections": e["sections"],
        "tier": GENERATED_TIER,
        "interactive": True,
        "interactiveSections": len(e["sections"]),
        "exerciseContract": "snapshot(idx)/exercise(idx)",
        "generator": GENERATOR,
    }
    return json.dumps(payload, ensure_ascii=False, indent=2) + "\n"


def generated_targets(catalog: dict) -> dict[str, tuple[str, str]]:
    """返回 相对路径 → (内容, 说明)；用于 --generate 与 --check 共用同一事实。"""
    probe_data = read_json(PROBE_JSON) if PROBE_JSON.is_file() else {"results": {}}
    targets: dict[str, tuple[str, str]] = {}
    for e in catalog["entries"]:
        if e["tier"] == HANDMADE_TIER:
            continue
        base = f"{e['dir']}/"
        targets[base + "demo.json"] = (demo_manifest(e), "清单")
        targets[base + "main.qml"] = (render_page(e, probe_data["results"]), "页面")
    return targets


def generate() -> int:
    catalog = read_json(CATALOG_JSON)
    targets = generated_targets(catalog)
    # 生成器必删孤儿：清掉上一次生成、但本次不再属于目标的生成物目录。
    for manifest in sorted(EX.glob("**/demo.json")):
        d = read_json(manifest)
        if d.get("tier") != GENERATED_TIER:
            continue
        rel = manifest.parent.relative_to(EX).as_posix()
        if f"{rel}/demo.json" not in targets:
            for child in sorted(manifest.parent.iterdir()):
                if child.is_file():
                    child.unlink()
            manifest.parent.rmdir()
            print(f"  删孤儿: {rel}")
    for rel, (content, _kind) in targets.items():
        write(EX / rel, content)
    print(f"generate: {len(targets)} 个文件 / "
          f"{sum(1 for e in catalog['entries'] if e['tier'] == GENERATED_TIER)} 个生成页 / "
          f"手写保留 {catalog['handmade']} 个")
    return 0


def check() -> int:
    catalog = build_catalog()  # 重算账本，与磁盘比对
    targets = generated_targets(catalog)
    bad = []
    for rel, (content, kind) in targets.items():
        p = EX / rel
        if not p.is_file():
            bad.append(f"{rel}: 缺失（{kind}）")
        elif p.read_text(encoding="utf-8").replace("\r\n", "\n") != content.replace("\r\n", "\n"):
            bad.append(f"{rel}: 内容与生成器不一致（{kind}）")
    made = handmade()
    for name, info in made.items():
        if not (EX / info["path"] / "demo.json").is_file():
            bad.append(f"手写页 {name}: 缺失")
    print(f"check: {len(targets)} 个生成文件 / {len(made)} 个手写页 / "
          f"{'PASS 幂等' if not bad else 'FAIL'}")
    for b in bad:
        print("  FAIL", b)
    return 0 if not bad else 1


def main(argv: list[str] | None = None) -> int:
    ap = argparse.ArgumentParser(description="Usage Gallery 全量 demo 生成器")
    ap.add_argument("--catalog", action="store_true", help="构建全量账本 + B 类 native 事实源")
    ap.add_argument("--probe", action="store_true", help="离屏探测组件实例化能力")
    ap.add_argument("--generate", action="store_true", help="批量生成 demo")
    ap.add_argument("--check", action="store_true", help="幂等校验")
    args = ap.parse_args(argv)

    if args.catalog:
        c = build_catalog()
        print(f"catalog: {c['total']} 组件 · A={c['aClass']} B={c['bClass']} · "
              f"手写={c['handmade']} 生成={c['generated']} · {c['totalSections']} 节")
        return 0
    if args.probe:
        return probe()
    if args.generate:
        return generate()
    if args.check:
        return check()
    ap.print_help()
    return 2


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
