# examples/controls/toggle_demo/main.py
"""NovaToggle 专门画廊启动器。

运行::

    python examples/controls/toggle_demo/main.py

依赖：conda ``pyside6_nova`` 环境（PySide6 6.12+、编辑态 pyside_nova 与 pyside-orbit）。
画廊内容全部在 ``main.qml``；顶栏三象分段选择器 ``NovaSegmented`` 真身在 orbit 仓，
故本启动器走 ``init_orbit()``（自动先 ``init_nova()`` 并挂两套 QML import 根，坑位 42），
一处注册即同时拿到 Nova.Controls 与 Nova.Orbit 模块。
"""
from __future__ import annotations

import sys
from pathlib import Path

from PySide6.QtGui import QGuiApplication
from PySide6.QtQml import QQmlApplicationEngine

from pyside_orbit import init_orbit

DEMO_DIR = Path(__file__).resolve().parent


def find_repo_root() -> Path:
    """向上探测含 ``src/pyside_nova`` 的仓库根，不写死目录层数。"""
    for candidate in (DEMO_DIR, *DEMO_DIR.parents):
        if (candidate / "src" / "pyside_nova").is_dir():
            return candidate
    return DEMO_DIR.parents[-1]


def main() -> int:
    app = QGuiApplication(sys.argv)
    app.setApplicationName("nova-toggle-gallery")

    engine = QQmlApplicationEngine()
    init_orbit(engine)  # 注册 Nova.* + Nova.Orbit.*（自动 init_nova，单引擎，坑位 42）

    # 按仓库惯例注入离线图标根；本画廊图标走 SVG path 直出，不依赖图标集文件。
    icons_dir = find_repo_root() / "icons"
    if (icons_dir / "mdi").is_dir():
        engine.rootContext().setContextProperty("novaIconLocalRoot", icons_dir.as_uri())

    engine.load(str(DEMO_DIR / "main.qml"))
    if not engine.rootObjects():
        return 1
    return app.exec()


if __name__ == "__main__":
    sys.exit(main())
