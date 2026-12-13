"""12-12 三次打磨验收：dark 模式下截 Basic 例，与 Quasar Basic.vue 官方截图逐项比对。"""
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
icons = ROOT / "icons"
if (icons / "mdi").is_dir():
    engine.rootContext().setContextProperty("novaIconLocalRoot", icons.as_uri())
engine.load(str(vg.HOST))
win = engine.rootObjects()[0]
for _ in range(60):
    app.processEvents()

loader = win.findChild(QObject, "demoLoader")
item = loader.property("item")
flick = win.findChild(QObject, "demoFlick")


def ev(expr: str):
    e = QQmlExpression(qmlContext(item), item, expr)
    val, undef = e.evaluate()
    return "ERR:" + e.error().toString() if e.hasError() else (None if undef else val)


# 与宿主切主题同一条路径（usage_host.qml: appPal.mode = code; NovaTheme.setDark(code !== "light")）
print("setDark:", ev("NovaTheme.setDark(true)"))
print("mode:", ev("pal.mode = 'dark'"))
for _ in range(60):
    app.processEvents()
time.sleep(0.5)
for _ in range(60):
    app.processEvents()

for q in ("pal.mode", "NovaTheme.isDark", "rBasic._dark", "rBasic._headerBg",
          "rBasic._leftBg", "rBasic._rightBg", "rBasic._pageBg", "rBasic._pageText",
          "NovaTheme.semanticBg(rBasic._headerBg)", "NovaTheme.semanticText(rBasic._pageText)",
          "rBasic.leftOpen", "rBasic.rightOpen", "rBasic.stateLine", "flick.contentHeight"):
    print("  ", q, "=", ev(q))

ev("flick.contentY = 0")
for _ in range(60):
    app.processEvents()
time.sleep(2.0)
for _ in range(60):
    app.processEvents()
img = QQuickWindow.grabWindow(win)
out = ROOT / "output" / "_probe_basic_dark.png"
print("shot", out.name, img.save(str(out), "PNG"), img.width(), img.height())

# 演练一次，确认语义色板不破坏门禁同路径
print("snapshot(1) before:", ev("snapshot(1)"))
ev("exercise(1)")
for _ in range(60):
    app.processEvents()
print("snapshot(1) after :", ev("snapshot(1)"))
print("=== Qt messages:", len(logs))
for m in logs[:20]:
    print("  ", m[:220])
