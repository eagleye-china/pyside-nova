# -*- coding: utf-8 -*-
"""T101 三象截图：宿主导 toggle_demo page，亮初始 / 亮演练后 / 深空。
复用 T100 截图骨架：grabWindow 静态、不装 Python 消息回调、applyTheme 双设 + 真实时间推进。"""
import json, sys, time
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / "output"
sys.path.insert(0, str(ROOT / "src"))
sys.path.insert(0, str(ROOT / "examples"))

from PySide6.QtCore import QObject
from PySide6.QtGui import QGuiApplication
from PySide6.QtQuick import QQuickWindow
from PySide6.QtQml import QQmlApplicationEngine, QQmlExpression, qmlContext
from pyside_orbit import init_orbit
import gallery_launch as gl

app = QGuiApplication([])
engine = QQmlApplicationEngine()
held = [engine]
init_orbit(engine)
items = gl.discover(ROOT / "examples")
engine.rootContext().setContextProperty("demoCatalogJson", json.dumps(items, ensure_ascii=False))
engine.rootContext().setContextProperty("initialDemo", "toggle_demo")
icons = ROOT / "icons"
if (icons / "mdi").is_dir():
    engine.rootContext().setContextProperty("novaIconLocalRoot", icons.as_uri())
engine.load(str(ROOT / "examples" / "gallery" / "usage_host.qml"))
roots = engine.rootObjects()
held.extend(roots)
assert roots
win = roots[0]


def ev(obj, expr):
    e = QQmlExpression(qmlContext(obj), obj, expr)
    v, _ = e.evaluate()
    if e.hasError():
        raise RuntimeError(f"{expr} -> {e.error().toString()}")
    return v


def pump(n=40):
    for _ in range(n):
        app.processEvents()


def shot(name):
    pump(20)
    img = QQuickWindow.grabWindow(win)  # 坑位 130：静态形式，win 是 QWindow 基类无实例方法
    ok = img.save(str(OUT / name))
    print("saved", name, ok, img.width(), img.height())


pump()
loader = win.findChild(QObject, "demoLoader")
page = loader.property("item")
held.append(page)
pump()

# 1) 亮色初始
ev(win, "host.applyTheme('light')")
ev(win, "host.themeMode = 'light'")
pump(60)
shot("t101_toggle_light_0.png")

# 2) 亮色全演练（14 节 exercise 全部走一遍）
for i in range(1, 15):
    ev(page, f"exercise({i})")
    pump(4)
pump(30)
shot("t101_toggle_light_1.png")

# 3) 深空（走分段器真实路径：applyTheme + themeMode 双设 + 真实时间推进）
ev(win, "host.themeMode = 'deepspace'")
ev(win, "host.applyTheme('deepspace')")
time.sleep(0.8)
pump(80)
shot("t101_toggle_deepspace.png")

print("theme readback:", ev(page, "appPal.mode"), ev(win, "host.themeMode"))
