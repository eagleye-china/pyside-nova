# tests/test_app_icons.py
# 迁移时间：星期五 2026-11-27 09:52 · T56 收缩：2026-12-09
"""品牌徽标资产回归（pyside-nova 归属）。

T56（2026-12-09）13 个提升组合壳连同其应用图标迁入 pyside-orbit：
``app-agent / app-aireport / app-chat / app-copilot / app-de / app-desktop /
app-flex / app-incubator / app-kiosk / app-mobile / app-orbit / app-smart /
app-wizard`` 共 13 枚 → ``pyside-orbit/src/pyside_orbit/resources/icons/``，
资产契约改由 ``pyside-orbit/tests/test_app_icons.py`` 守。

本库自此只保 **3 枚正式品牌徽标**，且必须证明 13 枚 app 图标**零残影**
（退场不留残影：既不能「多云一份」，也不能「还留旧拷贝」）。

纯静态 / 纯文本校验，不导入 PySide6，规避坑位 49 的 pytest 生命周期 SIGSEGV。
"""
from __future__ import annotations

import unittest
import xml.etree.ElementTree as ET
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
ICONS_DIR = ROOT / "src" / "pyside_nova" / "resources" / "icons"

BRAND_ICONS = (
    "pyside-nova-logo-sealed.svg",
    "pyside-nova-logo-sealed-mono.svg",
    "pyside-nova-logo-sealed-gold.svg",
)


class TestBrandIcons(unittest.TestCase):
    def test_three_brand_icons_exist_and_parse(self) -> None:
        self.assertEqual(len(BRAND_ICONS), 3)
        for name in BRAND_ICONS:
            path = ICONS_DIR / name
            self.assertTrue(path.is_file(), name)
            root = ET.fromstring(path.read_text(encoding="utf-8"))
            self.assertEqual(root.tag, "{http://www.w3.org/2000/svg}svg")

    def test_no_app_icon_residue(self) -> None:
        """13 枚 app 图标已随组件迁走：本库不得残留任何副本。"""
        residue = sorted(p.name for p in ICONS_DIR.glob("app-*.svg"))
        self.assertEqual(residue, [], f"app 图标残留：{residue}")

    def test_qrc_registers_only_brand_aliases(self) -> None:
        """qrc 别名同步收缩：/icons 下只留 3 枚品牌徽标。"""
        qrc = ET.parse(ROOT / "src" / "pyside_nova" / "resources" / "resources.qrc").getroot()
        aliases = {
            el.get("alias")
            for qres in qrc.findall("qresource")
            for el in qres.findall("file")
        }
        self.assertEqual(len(aliases), 3, aliases)
        for name in BRAND_ICONS:
            self.assertIn(name[: -len(".svg")], aliases, name)


if __name__ == "__main__":
    unittest.main()
