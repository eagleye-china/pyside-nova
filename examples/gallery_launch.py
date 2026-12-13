# examples/gallery_launch.py
# Usage Gallery 统一入口（scripts/build_app.py 的 PyInstaller 打包目标，历史 0.16.2 B3）。
"""pyside-nova Usage Gallery 统一入口。

开发期::

    python examples/gallery_launch.py                 # 统一宿主（自动发现所有 *_demo）
    python examples/gallery_launch.py --demo btn_demo # 直接落到某个组件页
    python examples/gallery_launch.py --list          # 打印 demo 清单与 Usage 覆盖率
    python examples/gallery_launch.py --verify        # 跑 Usage 覆盖门禁（逐 demo 离屏实例化）
    python examples/gallery_launch.py --legacy        # 旧的 23 页总览画廊

约定优于注册：每个 ``examples/<name>_demo/demo.json``（及既有
``examples/controls/<name>_demo/demo.json``）就是一个自描述的 Usage 页，
新增 demo 无需改本文件；本入口只负责发现、注入清单、装载统一宿主。

打包后：QML 资源随 PyInstaller ``--add-data examples->examples`` 进包，
从 ``sys._MEIPASS`` 解析（onefile 解压目录）。
"""

from __future__ import annotations

import argparse
import ctypes
import json
import subprocess
import sys
from ctypes import wintypes
from pathlib import Path

from PySide6.QtCore import QObject, QUrl, Slot
from PySide6.QtGui import QGuiApplication
from PySide6.QtQml import QQmlApplicationEngine
from pyside_orbit import (
    init_orbit,  # 自动 init_nova + 双根（NovaSegmented 三象选择器真身在 orbit）
)

REPO = Path(__file__).resolve().parents[1]

# 系统原生标题栏（Windows DWM）跟随三象主题。
# QML 的 ApplicationWindow.title 由 DWM 绘制，不读 QML 色板；切深空/暗色时
# 需显式开沉浸式暗色，否则窗口最上方那条系统栏仍是亮白色。
# DWMWA_USE_IMMERSIVE_DARK_MODE：Win10 1903~1909 用 19，20H1+/Win11 用 20；
# DWMWA_CAPTION_COLOR = 35（Win11）按 DemoPalette.qml 的 surface 上色。
_DWM_IMMERSIVE_DARK = (20, 19)
_DWM_CAPTION_COLOR = 35  # COLORREF 0x00BBGGRR
# 与 examples/_kit/DemoPalette.qml 的 surface 逐值对齐（R,G,B）
_CAPTION_RGB = {
    "light": None,
    "deepspace": (0x11, 0x19, 0x32),
    "dark": (0x1C, 0x1C, 0x21),
}
_BRIDGE_HOLDER: list[QObject] = []  # 防 GC：context property 只持有弱引用
# ctypes / Win32 边界只可能抛这几类，避免裸 except（ruff BLE001/S110）
_CTYPES_ERRORS = (AttributeError, OSError, TypeError, ValueError)


class TitleBarBridge(QObject):
    """把 QML 三象主题同步到 Windows 系统原生标题栏。

    非 Windows / offscreen（门禁子进程）下所有调用静默 no-op，
    不改变 QML 行为，也不产生 QML 级错误。
    """

    def __init__(self, engine: QQmlApplicationEngine) -> None:
        super().__init__()
        self._engine = engine

    def _hwnd(self) -> int:
        if sys.platform != "win32":
            return 0
        try:
            roots = self._engine.rootObjects()
            if not roots:
                return 0
            return int(roots[0].winId()) or 0  # type: ignore[arg-type]
        except (AttributeError, RuntimeError, TypeError, ValueError):
            return 0

    @staticmethod
    def _dwm_set(hwnd: int, attr: int, value) -> int:
        try:
            return int(
                ctypes.windll.dwmapi.DwmSetWindowAttribute(
                    wintypes.HWND(hwnd),
                    wintypes.DWORD(attr),
                    ctypes.byref(value),
                    ctypes.sizeof(value),
                )
            )
        except _CTYPES_ERRORS:
            return -1

    @Slot(str)
    def syncTheme(self, code: str) -> None:
        hwnd = self._hwnd()
        if not hwnd:
            return
        flag = ctypes.c_int(1 if code != "light" else 0)
        for attr in _DWM_IMMERSIVE_DARK:
            if self._dwm_set(hwnd, attr, flag) == 0:
                break
        rgb = _CAPTION_RGB.get(code)
        if rgb is not None:
            r, g, b = rgb
            color = ctypes.c_uint((b << 16) | (g << 8) | r)  # COLORREF 0x00BBGGRR
            self._dwm_set(hwnd, _DWM_CAPTION_COLOR, color)
        # 强制 DWM 重绘非客户区（失败仅影响外观重绘，可安全忽略）
        try:
            ctypes.windll.user32.SetWindowPos(
                wintypes.HWND(hwnd), None, 0, 0, 0, 0, 0x0001 | 0x0002 | 0x0020
            )  # NOSIZE|NOMOVE|FRAMECHANGED
        except _CTYPES_ERRORS:
            return


def resource_root() -> Path:
    """返回 examples/ 资源根目录（其下直接是 gallery/usage_host.qml）。

    开发期：本文件位于 <repo>/examples/gallery_launch.py，根 = 文件所在目录；
    打包后：--add-data examples->examples，根 = sys._MEIPASS/examples。
    历史 bug（0.16.2 B3）：开发期曾用文件所在目录再拼一层 examples/，
    得到不存在的 examples/examples/gallery/main.qml。
    """

    meipass = getattr(sys, "_MEIPASS", None)

    if getattr(sys, "frozen", False) and meipass:
        return Path(meipass) / "examples"

    return Path(__file__).resolve().parent


def discover(root: Path) -> list[dict]:
    """按 demo.json 约定发现全部 Usage 页（唯一事实源 = 各 demo 目录的 demo.json）。"""
    items: list[dict] = []
    for pattern in ("*_demo/demo.json", "controls/*_demo/demo.json"):
        for manifest in sorted(root.glob(pattern)):
            data = json.loads(manifest.read_text(encoding="utf-8"))
            entry = manifest.parent / data.get("entry", "main.qml")
            data["url"] = QUrl.fromLocalFile(str(entry)).toString()
            data["sectionCount"] = len(data.get("sections", []))
            data.setdefault("mode", "page")
            items.append(data)
    return sorted(items, key=lambda d: d["name"])


def print_list(items: list[dict]) -> None:
    total = sum(d["sectionCount"] for d in items)
    print(f"Usage Gallery · {len(items)} 个 demo / {total} 节 Quasar Usage")
    print(f"{'demo':<26} {'组件':<24} {'Quasar':<22} {'节':>3}  模式")
    print("-" * 86)
    for d in items:
        print(
            f"{d['name']:<26} {d['component']:<24} {d['quasar']:<22} "
            f"{d['sectionCount']:>3}  {d['mode']}"
        )
    print("-" * 86)
    print(f"合计 {total} 节 · 事实源 upstream/cache/usage-2.35.5/*.json")


def main(argv: list[str] | None = None) -> int:
    ap = argparse.ArgumentParser(description="pyside-nova Usage Gallery")
    ap.add_argument(
        "--demo", default="", help="初始落到哪个 demo 页（按 demo.json 的 name）"
    )
    ap.add_argument(
        "--list", action="store_true", help="只列 demo 清单与覆盖率，不启动 GUI"
    )
    ap.add_argument("--verify", action="store_true", help="跑 Usage 覆盖门禁后退出")
    ap.add_argument(
        "--legacy", action="store_true", help="启动旧 23 页总览画廊 gallery/main.qml"
    )
    args = ap.parse_args(argv)

    root = resource_root()
    items = discover(root)

    if args.list:
        print_list(items)
        return 0
    if args.verify:
        script = REPO / "scripts" / "verify_usage_gallery.py"
        return subprocess.run(
            [sys.executable, str(script)], check=False, cwd=str(REPO)
        ).returncode
    if not items and not args.legacy:
        print("未发现任何 *_demo/demo.json", file=sys.stderr)
        return 2

    app = QGuiApplication(sys.argv)
    app.setApplicationName("nova-usage-gallery")
    engine = QQmlApplicationEngine()
    init_orbit(engine)

    # 系统原生标题栏桥：QML 三象切换时调用 syncTheme(code)，把 DWM 沉浸式
    # 暗色与标题栏颜色同步。offscreen / 非 Windows 下自动 no-op。
    bridge = TitleBarBridge(engine)
    _BRIDGE_HOLDER.append(bridge)
    engine.rootContext().setContextProperty("titleBarBridge", bridge)

    icons = REPO / "icons"
    if (icons / "mdi").is_dir():
        engine.rootContext().setContextProperty("novaIconLocalRoot", icons.as_uri())

    qml = root / "gallery" / ("main.qml" if args.legacy else "usage_host.qml")
    if not args.legacy:
        # JSON 字符串注入 + QML 侧 JSON.parse：避开 Python QVariantList 在 QML 侧
        # Array.isArray() 恒 false 的坑位 70，同时让 demo 清单保持单一事实源。
        engine.rootContext().setContextProperty(
            "demoCatalogJson", json.dumps(items, ensure_ascii=False)
        )
        engine.rootContext().setContextProperty("initialDemo", args.demo)

    engine.load(QUrl.fromLocalFile(str(qml)))
    if not engine.rootObjects():
        return 1
    return app.exec()


if __name__ == "__main__":
    sys.exit(main())
