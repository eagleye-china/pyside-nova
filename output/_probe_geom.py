"""12-12 几何诊断：量出 DrawerRecipe.basic 内每层的 y/height/color，定位 Header 下方深色空带。"""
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
for _ in range(80):
    app.processEvents()
time.sleep(1.0)
for _ in range(80):
    app.processEvents()

loader = win.findChild(QObject, "demoLoader")
item = loader.property("item")


def ev(expr: str, obj=None):
    o = obj or item
    e = QQmlExpression(qmlContext(o), o, expr)
    val, undef = e.evaluate()
    return "ERR:" + e.error().toString() if e.hasError() else (None if undef else val)


# 找第一个 DrawerRecipe 实例（rBasic）
recipes = []


def collect(o, depth=0):
    for ch in o.children():
        cn = ch.metaObject().className()
        if "DrawerRecipe" in cn:
            recipes.append(ch)
        if depth < 45:
            collect(ch, depth + 1)


collect(item)
print("recipe instances:", len(recipes))
rb = recipes[0]

# 切到 dark，贴近用户截图环境；并在配方自身上下文求值内部 id
print("pal.mode set:", ev("pal.mode = 'dark'"))
print("pal.mode now:", ev("pal.mode"))
def evr(expr):
    e = QQmlExpression(qmlContext(rb), rb, expr)
    val, undef = e.evaluate()
    return "ERR:" + e.error().toString() if e.hasError() else (None if undef else val)
for q in ("head.height", "head.z", "leftDrawer.y", "leftDrawer.z", "leftDrawer.tint",
          "rightDrawer.y", "rightDrawer.x", "rightDrawer.width", "rightDrawer.tint",
          "layout.width", "layout.height", "layout.pageColor", "layout.pushLeft", "layout.pushRight",
          "root._page", "root._primary", "root._surfaceAlt", "root._surface", "_dual", "rightOpen"):
    print("  REC", q, "=", evr(q))
for _ in range(60):
    app.processEvents()
time.sleep(0.6)
for _ in range(60):
    app.processEvents()



def dump(o, depth=0, maxdepth=6, prefix=""):
    cn = o.metaObject().className()
    if any(k in cn for k in ("DrawerRecipe", "NovaLayout", "NovaHeader", "NovaToolbar",
                             "NovaToolbarTitle", "NovaDrawer", "NovaPage", "NovaScrollArea",
                             "FiftyRows", "Lorem", "Loader", "Rectangle", "QQuickRectangle")) \
            or o.objectName():
        def p(name, default="-"):
            v = o.property(name)
            return default if v is None or v == "" else str(v)
        print(f"{prefix}{'  '*depth}{cn[:38]:38s} objName={o.objectName():22s} "
              f"x={p('x'):>6} y={p('y'):>6} w={p('width'):>6} h={p('height'):>6} "
              f"color={p('color'):22s} tint={p('tint'):20s} vis={p('visible')}")
    if depth < maxdepth:
        for ch in o.children():
            dump(ch, depth + 1, maxdepth, prefix)


print("\n=== rBasic 树（相对坐标） ===")
dump(rb)

print("\n=== 关键表达式 ===")
for q in ("rBasic.width", "rBasic.height", "rBasic.pal.mode", "rBasic.leftOpen",
          "rBasic.rightOpen", "rBasic._page", "rBasic._surface", "rBasic._surfaceAlt",
          "rBasic._primary", "rBasic.stateLine", "flick.contentHeight"):
    print("  ", q, "=", ev(q))

print("\n=== Qt messages:", len(logs))
for m in logs[:20]:
    print("  ", m[:220])
