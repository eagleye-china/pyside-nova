# tests/test_t69_orbit_retired.py
# T69（2026-12-09）nova 1.19.0 退场契约：14 个 orbit 转发展开件删除，实现只在 pyside-orbit
"""1.19.0 「转发展开件退场」账实一致性契约。

背景（史料，逐字保留）::

    T55/T56：13 个提升组合壳的实现迁 pyside-orbit（`Nova.Orbit`），nova 侧留
             `@orbit-forward` 薄壳（9 行，`Orbit.<T> { }`）保老 import 零破坏。
    T58    ：NovaDataGrid 同法迁 orbit，另留 `pyside_nova.datagrid` Python 转发 shim。
    T69    ：CSA 明示「删除 nova 库迁移的 14 个组件，按 1.19.0 发版」——本文件锁退场。

不变量（与「退场不留残影」铁律一致）：

1. 14 个类型在 nova 侧**文件 / qmldir / 冻结面 / AI 包 / 组件页 / 站点数据**全部消失；
2. 14 个类型在 pyside-orbit 侧**仍全部有实现与导出**（能力零损失，只是 import 路径变化）；
3. `@orbit-forward` 解析分支、a11y 回读、`init_nova` 的 orbit 软接入、`pyside_nova.datagrid`
   shim 一并删除 —— 本库源码与脚本里不再有该标记的任何引用；
4. 破坏面公开登记：冻结面 175 → 161，`Nova.Composite.LayoutShell` 25 → 12。
"""
from __future__ import annotations

import importlib
import json
import re
import sys
from pathlib import Path

import pytest

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "scripts"))
NOVA_SRC = ROOT / "src" / "pyside_nova"
QML = NOVA_SRC / "qml" / "Nova"
LAY = QML / "Composite" / "LayoutShell"
CTL = QML / "Controls"
ORBIT = ROOT.parent / "pyside-orbit"

SHELLS = (
    "NovaSetupWizard", "NovaDesktop", "NovaMobile", "NovaFlexLayout", "NovaChat",
    "NovaAgent", "NovaDE", "NovaCopilot", "NovaAIReport", "NovaOrbit",
    "NovaIncubator", "NovaKiosk", "NovaSmart",
)
RETIRED = {f"Nova.Composite.LayoutShell.{n}" for n in SHELLS} | {"Nova.Controls.NovaDataGrid"}


def _manifest() -> dict:
    apis = sorted((ROOT / "api").glob("nova-api-*.json"),
                  key=lambda p: tuple(int(x) for x in p.stem.split("-")[-1].split(".")))
    return json.loads(apis[-1].read_text(encoding="utf-8"))


# ── 1. nova 侧：文件 / qmldir / 冻结面 ──────────────────────────────
def test_shell_files_removed() -> None:
    for name in SHELLS:
        assert not (LAY / f"{name}.qml").exists(), f"{name}.qml 残影"
    assert not (CTL / "NovaDataGrid.qml").exists(), "NovaDataGrid.qml 残影"


def test_qmldir_no_longer_exports_retired() -> None:
    text = (LAY / "qmldir").read_text(encoding="utf-8")
    exports = [l.split()[0] for l in text.splitlines()
               if l.strip() and not l.strip().startswith("#")
               and not l.strip().startswith("module ")]
    assert sorted(exports) == sorted(
        ["NovaSidebar", "NovaTopNavigation", "NovaDualSide", "NovaTabShell",
         "NovaThreeColumn", "NovaCompare", "NovaCardGrid", "NovaModal",
         "NovaDrawerPanel", "NovaBlankPage", "NovaWindow", "NovaMediaPlayer"])
    controls = (CTL / "qmldir").read_text(encoding="utf-8")
    assert "NovaDataGrid 1.0" not in controls


def test_freeze_drops_exactly_the_fourteen() -> None:
    man = _manifest()
    assert man["apiVersion"] == "1.19.0"
    assert man["counts"]["total"] == 161
    assert man["counts"]["modules"]["Nova.Composite.LayoutShell"] == 12
    assert man["counts"]["modules"]["Nova.Controls"] == 116
    assert not (RETIRED & set(man["types"])), sorted(RETIRED & set(man["types"]))


def test_a11y_matrix_drops_the_fourteen() -> None:
    import check_a11y

    for name in SHELLS:
        assert name not in check_a11y.TABLE["Composite/LayoutShell"], name
    assert "NovaDataGrid" not in check_a11y.TABLE["Controls"]


def test_generated_docs_have_no_retired_pages() -> None:
    for name in SHELLS:
        assert not (ROOT / "docs" / "components" / f"{name}.md").exists(), name
        assert not (ROOT / "docs" / "ai" / "api" / f"Nova.Composite.LayoutShell.{name}.json").exists(), name
    assert not (ROOT / "docs" / "ai" / "api" / "Nova.Controls.NovaDataGrid.json").exists()


# ── 2. orbit 侧：能力零损失 ─────────────────────────────────────────
def test_orbit_still_owns_all_fourteen() -> None:
    if not ORBIT.is_dir():
        pytest.skip("pyside-orbit 未检出（独立 clone 场景）")
    qmldir = (ORBIT / "src/pyside_orbit/qml/Nova/Orbit/qmldir").read_text(encoding="utf-8")
    for name in (*SHELLS, "NovaDataGrid"):
        assert re.search(rf"^{name} 1\.0 ", qmldir, re.M), f"orbit qmldir 未导出 {name}"
    for name in SHELLS:
        assert list((ORBIT / "src/pyside_orbit/qml/Nova/Orbit").rglob(f"{name}.qml")), name
    assert (ORBIT / "src/pyside_orbit/qml/Nova/Orbit/Controls/NovaDataGrid.qml").is_file()


def test_orbit_freeze_keeps_members() -> None:
    if not ORBIT.is_dir():
        pytest.skip("pyside-orbit 未检出")
    man = json.loads((ORBIT / "api/orbit-api-0.3.0.json").read_text(encoding="utf-8"))
    for name in SHELLS:
        entry = man["types"][f"Nova.Orbit.{name}"]
        assert entry["props"], f"{name} 在 orbit 冻结面零属性"
    grid = man["types"]["Nova.Orbit.NovaDataGrid"]
    assert (len(grid["props"]), len(grid["signals"]), len(grid["methods"])) == (61, 17, 15)


# ── 3. 退场不留残影：机制与 shim ────────────────────────────────────
def test_no_orbit_forward_machinery_left() -> None:
    """标记本身与解析分支都要退场：QML 不得再带标记行，脚本不得再有解析实现。"""
    marked = [p.relative_to(ROOT).as_posix()
              for p in NOVA_SRC.rglob("*.qml")
              if "@orbit-forward:" in p.read_text(encoding="utf-8", errors="ignore")]
    assert marked == [], f"转发标记残影：{marked}"
    for rel in ("check_a11y.py", "gen_api_freeze.py", "gen_apidocs.py",
                "check_api_freeze.py", "audit_ceiling.py"):
        text = (ROOT / "scripts" / rel).read_text(encoding="utf-8")
        for sym in ("_forward_src(", "FORWARD_MARK", "_orbit_qml_map(", "forward_src("):
            assert sym not in text, f"{rel} 仍残留解析实现：{sym}"


def test_python_datagrid_shim_removed() -> None:
    assert not (NOVA_SRC / "datagrid").exists(), "pyside_nova/datagrid 转发 shim 残影"
    with pytest.raises(ModuleNotFoundError):
        importlib.import_module("pyside_nova.datagrid")


def test_init_nova_no_longer_soft_imports_orbit() -> None:
    text = (NOVA_SRC / "__init__.py").read_text(encoding="utf-8")
    assert "pyside_orbit" not in text
    assert "_register_orbit_import_path" not in text


def test_gallery_pages_unchanged() -> None:
    text = (ROOT / "examples/gallery/main.qml").read_text(encoding="utf-8")
    assert "NovaDataGrid" not in text
    assert len(re.findall(r"ListElement \{ label:", text)) == 25
