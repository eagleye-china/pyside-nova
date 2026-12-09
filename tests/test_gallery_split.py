# tests/test_gallery_split.py
# T57（2026-12-09）画廊拆分契约：nova 只留 10 个布局原语页，13 个提升壳页归 pyside-orbit
"""画廊拆分契约：两侧各管自己，不再混装。

T55/T56 把 13 个提升组合壳的实现与 demo 迁往 pyside-orbit 后，`layout_shells.qml`
这个「组合根容器独立画廊」若继续混装，会出现「nova 演示页里跑 orbit 组件」的错位。
T57 拆为：
  - nova：10 个 Quasar Layout 对标原语页（`import Nova.Composite.LayoutShell`）
  - orbit：13 个提升组合壳页（`import Nova.Orbit`，含 Kiosk/Smart 首次获得独立页）
"""
from __future__ import annotations

import re
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
GALLERY = ROOT / "examples" / "gallery" / "layout_shells.qml"
ORBIT_GALLERY = ROOT.parent / "pyside-orbit" / "examples" / "gallery" / "layout_shells.qml"

PRIMITIVES = {
    "NovaSidebar", "NovaTopNavigation", "NovaDualSide", "NovaTabShell",
    "NovaThreeColumn", "NovaCompare", "NovaCardGrid", "NovaModal",
    "NovaDrawerPanel", "NovaBlankPage",
}
ELEVATED = {
    "NovaSetupWizard", "NovaDesktop", "NovaMobile", "NovaFlexLayout", "NovaChat",
    "NovaAgent", "NovaDE", "NovaCopilot", "NovaAIReport", "NovaOrbit",
    "NovaIncubator", "NovaKiosk", "NovaSmart",
}


def _names(qml: Path) -> list[str]:
    text = qml.read_text(encoding="utf-8")
    m = re.search(r"shellNames:\s*\[(.*?)\]", text, re.S)
    assert m, f"{qml} 缺 shellNames"
    return re.findall(r'"([^"]+)"', m.group(1))


def test_nova_gallery_is_primitives_only() -> None:
    names = _names(GALLERY)
    assert set(names) == PRIMITIVES, f"nova 画廊页名不符：多={set(names) - PRIMITIVES} 缺={PRIMITIVES - set(names)}"
    assert len(names) == 10


def test_nova_gallery_does_not_import_orbit() -> None:
    text = GALLERY.read_text(encoding="utf-8")
    assert "import Nova.Composite.LayoutShell" in text
    assert "Nova.Orbit" not in text, "nova 画廊不应再引 Nova.Orbit（13 组件页在 orbit）"
    for t in ELEVATED:
        assert f"id: pg{t[4:]}" not in text and f"{{ id: pg{t[4:]};" not in text, f"nova 画廊残留 {t} 页"


def test_nova_gallery_page_components_match_names() -> None:
    text = GALLERY.read_text(encoding="utf-8")
    pages = re.findall(r"^    Component \{ id: (pg\w+);", text, re.M)
    assert len(pages) == 10, f"页组件数 {len(pages)} ≠ 10"
    # shellPages 数组长度与页名一致（防止漏挂）
    m = re.search(r"shellPages:\s*\[(.*?)\]", text, re.S)
    assert m and len([x for x in m.group(1).split(",") if x.strip()]) == 10


def test_orbit_gallery_covers_13() -> None:
    if not ORBIT_GALLERY.is_file():
        import pytest

        pytest.skip("pyside-orbit 未检出（独立 clone 场景）")
    names = _names(ORBIT_GALLERY)
    assert set(names) == ELEVATED, f"orbit 画廊页名不符：多={set(names) - ELEVATED} 缺={ELEVATED - set(names)}"
    assert len(names) == 13
    text = ORBIT_GALLERY.read_text(encoding="utf-8")
    assert "import Nova.Orbit" in text
    assert "Nova.Composite.LayoutShell" not in text
