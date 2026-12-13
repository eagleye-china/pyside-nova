"""12-12 二次打磨验收探针：MiniClickEvent 展开态 + NovaAvatar 在线图加载状态。"""
from __future__ import annotations

import json
import os
import sys
import time
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
os.environ["QT_QPA_PLATFORM"] = "offscreen"
os.environ.setdefault("QT_QPA_FONTDIR", "C:/Windows/Fonts")
sys.path.insert(0, str(ROOT / "scripts"))
sys.path.insert(0, str(ROOT / "src"))
sys.path.insert(0, str(ROOT / "examples"))

from PySide6.QtCore import QObject, qInstallMessageHandler  # noqa: E402
from PySide6.QtGui import QGuiApplication  # noqa: E402
from PySide6.QtQml import QQmlApplicationEngine, QQmlExpression, qmlContext  # noqa: E402
from PySide6.QtQuick import QQuickWindow  # noqa: E402
from pyside_orbit import init_orbit  # noqa: E402
import verify_usage_gallery as vg  # noqa: E402

logs: list[str] = []
qInstallMessageHandler(lambda mode, ctx, msg: logs.append(str(msg)))
app = QGuiApplication([])
engine = QQmlApplicationEngine()
init_orbit(engine)
items = vg.discover()
engine.rootContext().setContextProperty("demoCatalogJson", json.dumps(items, ensure_ascii=False))
engine.rootContext().setContextProperty("initialDemo", "drawer_demo")
engine.load(str(vg.HOST))
win = engine.rootObjects()[0]
for _ in range(60):
    app.processEvents()
flick = win.findChild(QObject, "demoFlick")
item = win.findChild(QObject, "demoLoader").property("item")


def ev(expr: str):
    e = QQmlExpression(qmlContext(item), item, expr)
    val, undef = e.evaluate()
    return "ERR:" + e.error().toString() if e.hasError() else (None if undef else val)


def pump(n: int = 60, sleep: float = 0.4) -> None:
    for _ in range(n):
        app.processEvents()
    time.sleep(sleep)
    for _ in range(n):
        app.processEvents()


def canvases():
    out = []

    def walk(o, d=0):
        for ch in o.children():
            if "Canvas" in ch.metaObject().className() or ch.property("_status") is not None:
                out.append(ch)
            if d < 40:
                walk(ch, d + 1)
    walk(item)
    return out


pump(100, 1.0)
print("before:", ev("rMiniClick.stateLine"))
print("canvases:", [(c.metaObject().className(), c.property("_status")) for c in canvases()])
for i in range(45):
    cs = canvases()
    if cs and all(c.property("_status") == "loaded" for c in cs):
        break
    pump(50, 0.8)
print("canvas wait rounds:", i + 1)
print("canvas status after wait:", [(c.metaObject().className(), c.property("_status")) for c in canvases()])

# 展开 MiniClickEvent：与演练按钮 / 门禁 exercise 同路径
ev("exercise(3)")
pump()
print("after :", ev("rMiniClick.stateLine"))
ev("flick.contentY = 1800")
pump()
print("y =", ev("flick.contentY"))
img = QQuickWindow.grabWindow(win)
print("shot expanded:", img.save(str(ROOT / "output" / "_probe_mini_click_expanded.png"), "PNG"))

# 头图段再截一次（等待 Canvas 后）
ev("flick.contentY = 420")
pump()
img = QQuickWindow.grabWindow(win)
print("shot header:", img.save(str(ROOT / "output" / "_probe_header_avatar_loaded.png"), "PNG"))
print("Qt messages:", len(logs))
for m in logs[:20]:
    print("  ", m[:200])
