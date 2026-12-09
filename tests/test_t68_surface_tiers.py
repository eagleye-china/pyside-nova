# tests/test_t68_surface_tiers.py
# T68 回归：冻结面「缩进定层」口径（与 pyside-orbit 同口径）与门禁护栏
"""冻结面缩进定层的回归护栏（T68）。

背景：T58 把 `PROP_RE` 放宽到「可选 readonly + 类型两段」后，行级正则把 QML 里
**委托 / 内联组件作用域**的声明也当成组件公开成员收进冻结面 ——
`NovaBtnToggle` 的 `ro on:bool`、`NovaDataGrid` 的 19 项委托属性、`NovaTree` 的
18 项节点属性，以及一批 `onXxxChanged()` 回调名。共 42 类型 / 150 条签名。

修法（T67 在 orbit、T68 在 nova）：**只有缩进等于本文件成员最小缩进的行才算
组件级成员**；注释先逐行剥掉（跨行 `re.sub` 会把两侧拼成一行，拼出 0 缩进行
就会把整个文件滤空）。

本模块锁四件事：
1. 委托 / 内联组件里的声明不进冻结面；
2. 注释里的伪声明既不进面、也不参与定层；
3. 默认值与行内注释仍从**原文**取（定层不能把文档洗掉）；
4. 门禁 `check_surface_tiers` **能真的变红**（污染 / 漏收 / 重复 / 空 props 四类反例）。
"""
from __future__ import annotations

import json
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "scripts"))

import check_api_freeze as caf
import gen_api_freeze as freeze
from gen_apidocs import parse_qml

QML = ROOT / "src" / "pyside_nova" / "qml" / "Nova"


# ── 1. 委托 / 内联组件作用域不进冻结面 ────────────────────────────────
DELEGATE_QML = """\
// src/pyside_nova/qml/Nova/Controls/NovaProbe.qml
// 探针组件
import QtQuick

Item {
    id: root
    property string label: "hi"           // 公开属性
    signal activated(string key)

    function rootFn(a) { return a }

    Repeater {
        model: 3
        delegate: Item {
            property var opt: null            // 委托属性：不该进面
            readonly property bool on: true    // T67 的 ro on:bool 同款
            function onCountChanged() { }      // 回调名：不该进面
        }
    }

    component Inner: Item {
        property int depth: 0                  // 内联组件成员：不该进面
        function innerFn() { }
    }
}
"""


def test_delegate_and_inline_component_members_excluded(tmp_path):
    p = tmp_path / "NovaProbe.qml"
    p.write_text(DELEGATE_QML, encoding="utf-8")
    info = parse_qml(p)
    names = {x["name"] for x in info["properties"]}
    assert names == {"label"}, names
    assert [s["name"] for s in info["signals"]] == ["activated"]
    assert [m["name"] for m in info["methods"]] == ["rootFn"]


def test_comment_only_declarations_ignored(tmp_path):
    """块注释里的伪码不得进面，也不得把最小缩进拉到 0（跨行 re.sub 的经典坑）。"""
    text = """\
// src/pyside_nova/qml/Nova/Controls/NovaProbe.qml
// 探针
import QtQuick

Item {
    /*
property int ghost: 1
function ghostFn() { }
    */
    // property int lineGhost: 2
    property int real: 3
}
"""
    p = tmp_path / "NovaProbe.qml"
    p.write_text(text, encoding="utf-8")
    info = parse_qml(p)
    assert [x["name"] for x in info["properties"]] == ["real"]


def test_comment_stripping_keeps_line_count(tmp_path):
    """剥注释保留行数 —— 否则行号与缩进全错位（定层失效的第一现场）。"""
    text = "a\n/* x\ny */\nb"
    from gen_apidocs import _strip_comments
    assert len(_strip_comments(text).splitlines()) == 4


# ── 2. 文档字段仍从原文取 ────────────────────────────────────────────
def test_default_and_doc_survive_tiering(tmp_path):
    p = tmp_path / "NovaProbe.qml"
    p.write_text(DELEGATE_QML, encoding="utf-8")
    prop = parse_qml(p)["properties"][0]
    assert prop["default"] == ': "hi"'
    assert prop["doc"] == "公开属性"
    assert prop["line"] == 7


# ── 3. 真库：不存在污染项 ────────────────────────────────────────────
def _manifest() -> dict:
    apis = sorted((ROOT / "api").glob("nova-api-*.json"),
                  key=lambda p: tuple(int(x) for x in p.stem.split("-")[-1].split(".")))
    return json.loads(apis[-1].read_text(encoding="utf-8"))


def test_no_delegate_members_anywhere():
    """全库冻结面不得出现 `on` 这类委托属性（T68 前的污染标志物）。"""
    man = _manifest()
    hits = [f"{t}.{p}" for t, info in man["types"].items() for p in info["props"]
            if p == "on:bool" or p == "ro on:bool"]
    assert not hits, hits


def test_retired_types_absent_from_freeze():
    """T69 退场的 14 个类型不得再出现在 nova 冻结面（实现归 orbit）。"""
    man = _manifest()
    gone = {"Nova.Controls.NovaDataGrid"} | {
        f"Nova.Composite.LayoutShell.{n}" for n in (
            "NovaSetupWizard", "NovaDesktop", "NovaMobile", "NovaFlexLayout", "NovaChat",
            "NovaAgent", "NovaDE", "NovaCopilot", "NovaAIReport", "NovaOrbit",
            "NovaIncubator", "NovaKiosk", "NovaSmart")}
    assert not (gone & set(man["types"])), sorted(gone & set(man["types"]))
# ── 4. 门禁必须能变红（反例四类，防假门禁）───────────────────────────
def _probe_tree(tmp_path: Path, text: str) -> Path:
    qml = tmp_path / "src" / "pyside_nova" / "qml" / "Nova" / "Controls"
    qml.mkdir(parents=True, exist_ok=True)
    (qml / "NovaProbe.qml").write_text(text, encoding="utf-8")
    return tmp_path


def _probe_current(props, signals=(), methods=()) -> dict:
    return {"types": {"Nova.Controls.NovaProbe": {
        "module": "Nova.Controls", "file": "Nova/Controls/NovaProbe.qml",
        "kind": "component", "a11y": "decorative",
        "props": list(props), "signals": list(signals), "methods": list(methods),
    }}}


def _tier_report(tmp_path, current) -> list[str]:
    rep = caf.Report(quiet=True)
    caf.check_surface_tiers(current, rep, root=tmp_path)
    return rep.hygiene


def test_gate_flags_polluted_surface(tmp_path):
    """反例：把委托属性写进冻结面（模拟行级口径回归）→ 必须红。"""
    root = _probe_tree(tmp_path, DELEGATE_QML)
    bad = _tier_report(root, _probe_current(["label:string", "ro on:bool"]))
    assert any("非根层成员" in b and "on:bool" in b for b in bad), bad


def test_gate_flags_missing_root_member(tmp_path):
    """反例：根层成员没进冻结面（漏收）→ 必须红。"""
    root = _probe_tree(tmp_path, DELEGATE_QML)
    bad = _tier_report(root, _probe_current([], ["activated(string key)"], ["rootFn(a)"]))
    assert any("漏收根层成员" in b and "label:string" in b for b in bad), bad


def test_gate_flags_duplicate_member(tmp_path):
    root = _probe_tree(tmp_path, DELEGATE_QML)
    bad = _tier_report(root, _probe_current(
        ["label:string", "label:string"], ["activated(string key)"], ["rootFn(a)"]))
    assert any("重复项" in b for b in bad), bad


def test_gate_flags_empty_props_outside_baseline(tmp_path):
    root = _probe_tree(tmp_path, DELEGATE_QML)
    bad = _tier_report(root, _probe_current([], ["activated(string key)"], ["rootFn(a)"]))
    assert any("props 为空但不在基线白名单" in b for b in bad), bad


def test_gate_green_on_clean_tree(tmp_path):
    root = _probe_tree(tmp_path, DELEGATE_QML)
    bad = [b for b in _tier_report(
        root, _probe_current(["label:string"], ["activated(string key)"], ["rootFn(a)"]))
        if "NovaProbe" in b]
    assert not bad, bad


def test_gate_green_on_real_repo():
    rep = caf.Report(quiet=True)
    caf.check_surface_tiers(freeze.collect(), rep)
    assert not rep.hygiene, rep.hygiene[:5]
