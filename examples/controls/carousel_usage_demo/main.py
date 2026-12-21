# examples/controls/carousel_usage_demo/main.py
"""NovaCarousel · Quasar v2.36.0 Carousel Usage 完现演示（pyside-nova 真实组件）。

与 HarmonyOS/Nova-ArkUI 的 CarouselDemo.ets 形成跨端对照：同一份官方 Usage 法源、
同一组官方图标/图片资源、同样的 #1976d2 主色与 #ffeb3b 导航色。

运行（conda pyside6_nova）：
    python examples/controls/carousel_usage_demo/main.py
    python examples/controls/carousel_usage_demo/main.py --height 1500        # 一屏看全三例
    python examples/controls/carousel_usage_demo/main.py --shot output/carousel_usage_demo.png --height 1500

边界：只新增 examples 下演示程序与资源；不改 pyside-nova 库源码、不发布、不注册、零 commit/push。
"""

from __future__ import annotations

import os
import sys
import time
from pathlib import Path

from PySide6.QtCore import QTimer, QtMsgType, qInstallMessageHandler
from PySide6.QtGui import QGuiApplication
from PySide6.QtQml import QQmlApplicationEngine
from PySide6.QtQuick import QQuickWindow

from pyside_nova import init_nova

MESSAGES: list[tuple[int, str]] = []


def _qt_handler(mode, _ctx, msg: str) -> None:
    MESSAGES.append((int(mode), msg))


def _take_args(argv: list[str]) -> tuple[list[str], str | None, int]:
    rest = list(argv)
    shot: str | None = None
    height = 1060
    if "--shot" in rest:
        i = rest.index("--shot")
        shot = rest[i + 1] if i + 1 < len(rest) else None
        del rest[i:i + 2]
    if "--height" in rest:
        i = rest.index("--height")
        try:
            height = int(rest[i + 1])
        except (IndexError, ValueError):
            height = 1060
        del rest[i:i + 2]
    return rest, shot, height


def main() -> int:
    rest, shot, height = _take_args(sys.argv[1:])
    if shot:
        # 无 GUI 取证走 offscreen（与 commercial 侧 shot_pages.py 同口径）
        os.environ.setdefault("QT_QPA_PLATFORM", "offscreen")
        if sys.platform == "win32":
            fonts = Path(os.environ.get("WINDIR", "C:/Windows")) / "Fonts"
            if fonts.exists():
                os.environ.setdefault("QT_QPA_FONTDIR", fonts.as_posix())

    qInstallMessageHandler(_qt_handler)
    app = QGuiApplication([sys.argv[0]] + rest)
    app.setApplicationName("nova-carousel-usage-demo")

    engine = QQmlApplicationEngine()
    init_nova(engine)  # 注册 Nova.* QML 模块（单引擎，坑位 42）
    engine.rootContext().setContextProperty("demoWindowHeight", height)

    qml_file = Path(__file__).resolve().parent / "main.qml"
    engine.load(qml_file.as_uri())
    if not engine.rootObjects():
        print("[nova] QML load failed")
        return 1

    if shot:
        win = engine.rootObjects()[0]

        def capture() -> None:
            out = Path(shot)
            out.parent.mkdir(parents=True, exist_ok=True)
            # offscreen 下渲染线程需真实时间推进，否则抓到旧帧（commercial/shot_pages.py 同口径）
            for _ in range(30):
                app.processEvents()
            time.sleep(0.5)
            for _ in range(30):
                app.processEvents()
            img = QQuickWindow.grabWindow(win)
            ok = (not img.isNull()) and img.save(str(out), "PNG")
            print(f"[nova] screenshot={out} size={img.width()}x{img.height()} saved={ok}", flush=True)
            errs = [m for level, m in MESSAGES
                    if level >= int(QtMsgType.QtCriticalMsg)
                    or any(k in m for k in ("ReferenceError", "TypeError", "Cannot assign",
                                            "is not defined", "Cannot read property", "Error"))]
            print(f"[nova] QML 运行时错误 {len(errs)} 条", flush=True)
            for m in errs[:8]:
                print("   ", m[:200], flush=True)
            # offscreen 下 QGuiApplication 析构偶发崩溃（commercial 侧同口径），取证完直接退出
            os._exit(0 if ok else 1)

        QTimer.singleShot(1200, capture)

    return app.exec()


if __name__ == "__main__":
    sys.exit(main())
