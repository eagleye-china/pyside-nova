"""12-12 B 路配方层试点真机截图探针（一次性，非产品代码）。

加载统一宿主 usage_host.qml 到 drawer_demo，滚动 demoFlick 逐段截图，
并打印 Qt 消息流，用于确认 Quasar QDrawer Usage 9 例是否真实渲染。
"""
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
from PySide6.QtQuick import QQuickWindow  # noqa: E402,F401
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
roots = engine.rootObjects()
win = roots[0]
for _ in range(40):
    app.processEvents()

flick = win.findChild(QObject, "demoFlick")
loader = win.findChild(QObject, "demoLoader")
item = loader.property("item")
print("item:", item is not None, "flick:", flick is not None)
print("contentHeight:", flick.property("contentHeight") if flick else None)
print("snapshot(1):", item.property("stateLine") if item else None)


def ev(expr: str):
    e = QQmlExpression(qmlContext(item), item, expr)
    val, undef = e.evaluate()
    return "ERR:" + e.error().toString() if e.hasError() else (None if undef else val)


for q in ("col.height", "col.implicitHeight", "c1.height", "c1.implicitHeight",
          "rBasic.implicitHeight", "rBasic.height", "flick.contentHeight"):
    print("  ", q, "=", ev(q))


def pump(n: int = 40) -> None:
    for _ in range(n):
        app.processEvents()
    time.sleep(0.6)
    for _ in range(n):
        app.processEvents()


def shoot(name: str) -> None:
    img = QQuickWindow.grabWindow(win)
    out = ROOT / "output" / name
    print("shot", name, img.save(str(out), "PNG"), img.width(), img.height())


pump(100)
time.sleep(6.0)
for _ in range(80):
    app.processEvents()

# 遍历对象树，核查 NovaImg / Canvas 在线资源状态
seen = {}
hp = []
def walk(o, depth=0):
    for ch in o.children():
        cn = ch.metaObject().className()
        seen[cn] = seen.get(cn, 0) + 1
        if cn == "HeaderPicture":
            hp.append(ch)
        if any(k in cn for k in ("NovaImg", "HeaderPicture", "NovaAvatar", "NovaDrawer")):
            print("  ", cn, "src=", ch.property("src"),
                  "status=", ch.property("status"),
                  "w=", ch.property("width"), "h=", ch.property("height"))
        if depth < 40:
            walk(ch, depth + 1)
walk(item)
print("  walk types:", len(seen), "objects:", sum(seen.values()))
print("  nova-ish:", {k: v for k, v in seen.items() if "Nova" in k or "Image" in k})
for i in range(20):
    if hp and hp[0].property("status") == "loaded":
        break
    for _ in range(50):
        app.processEvents()
    time.sleep(1)
print("  HeaderPicture.status after wait:", hp[0].property("status") if hp else "absent")
positions = [
    (0, "_probe_drawer_recipe_01_basic.png"),
    (420, "_probe_drawer_recipe_02_headerpicture.png"),
    (860, "_probe_drawer_recipe_03_menu.png"),
    (1320, "_probe_drawer_recipe_04_seamless.png"),
    (1800, "_probe_drawer_recipe_05_desktop_mini.png"),
    (2500, "_probe_drawer_recipe_06_mini.png"),
    (3200, "_probe_drawer_recipe_07_overlay.png"),
    (3900, "_probe_drawer_recipe_08_tail.png"),
]
for y, name in positions:
    ev("flick.contentY = %d" % y)
    pump()
    print("  y =", ev("flick.contentY"), "H =", ev("flick.contentHeight"))
    shoot(name)

print("=== Qt messages:", len(logs))
for m in logs[:40]:
    print("  ", m[:220])

# 诊断：Qt 网络栈能否拿到 cdn.quasar.dev 的两张在线图
from PySide6.QtCore import QUrl  # noqa: E402
from PySide6.QtQml import QQmlComponent  # noqa: E402
comp = QQmlComponent(engine)
comp.setData(
    b'import QtQuick\n'
    b'import Nova.Controls\n'
    b'Item { property string s1: a.status === Image.Ready ? "ready" : '
    b'(a.status === Image.Error ? "error" : "loading"); '
    b'property string s2: b.status === Image.Ready ? "ready" : '
    b'(b.status === Image.Error ? "error" : "loading"); '
    b'Image { id: a; source: "https://cdn.quasar.dev/img/material.png" } '
    b'Image { id: b; source: "https://cdn.quasar.dev/img/boy-avatar.png" } }',
    QUrl.fromLocalFile(str(vg.HOST)),
)
if comp.isError():
    print("diag component error:", comp.errorString())
else:
    obj = comp.create()
    for _ in range(80):
        app.processEvents()
    time.sleep(3)
    for _ in range(80):
        app.processEvents()
    print("diag Image.status material.png =", obj.property("s1"),
          "boy-avatar.png =", obj.property("s2"))
