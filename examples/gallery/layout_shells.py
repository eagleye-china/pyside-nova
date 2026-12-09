# examples/gallery/layout_shells.py
# 布局原语独立画廊启动入口：python examples/gallery/layout_shells.py
"""10 项布局原语独立预览画廊（组合宪法 0.2.0 Gallery 门禁）。

与主画廊 main.py 分离，避免触碰 4000+ 行主文件；可独立加载、逐项调参、明暗切换。
T57（2026-12-09）：13 个提升组合壳的实现迁 pyside-orbit 后，本画廊只留 10 个
Quasar Layout 对标原语；13 组件页在 pyside-orbit/examples/gallery/layout_shells.py。
"""
import sys
from pathlib import Path

from PySide6.QtGui import QGuiApplication
from PySide6.QtQml import QQmlApplicationEngine

from pyside_nova import init_nova

ROOT = Path(__file__).resolve().parents[2]


def main() -> int:
    app = QGuiApplication(sys.argv)
    app.setApplicationName("pyside-nova-layout-primitives")

    engine = QQmlApplicationEngine()
    init_nova(engine)

    icons_dir = ROOT / "icons"
    if icons_dir.is_dir():
        engine.rootContext().setContextProperty("novaIconLocalRoot", icons_dir.as_uri())

    qml_file = Path(__file__).resolve().parent / "layout_shells.qml"
    engine.load(str(qml_file))
    if not engine.rootObjects():
        return 1
    return app.exec()


if __name__ == "__main__":
    sys.exit(main())
