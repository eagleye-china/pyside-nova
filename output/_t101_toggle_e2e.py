# -*- coding: utf-8 -*-
"""T101 端到端取证：宿主持久化加载 toggle_demo，逐节 exercise 前后读 DemoCard.status，
并验证 appPal.mode 随宿主 pal.mode 三象切换。复用门禁骨架（坑位 77/117/130）。"""
import json, sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "src"))
sys.path.insert(0, str(ROOT / "examples"))

from PySide6.QtCore import QObject
from PySide6.QtGui import QGuiApplication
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
assert roots, "host load failed"
win = roots[0]


def wev(expr):
    e = QQmlExpression(qmlContext(win), win, expr)
    v, undef = e.evaluate()
    if e.hasError():
        raise RuntimeError(f"win expr failed: {expr} -> {e.error().toString()}")
    return None if undef else v


def pump(n=40):
    for _ in range(n):
        app.processEvents()


pump()
loader = win.findChild(QObject, "demoLoader")
assert loader is not None, "demoLoader missing"
page = loader.property("item")
assert page is not None, "page item None"
held.append(page)
pump()


def pev(expr):
    e = QQmlExpression(qmlContext(page), page, expr)
    v, undef = e.evaluate()
    if e.hasError():
        raise RuntimeError(f"page expr failed: {expr} -> {e.error().toString()}")
    return None if undef else v


# 契约确认
assert pev("componentName") == "NovaToggle", pev("componentName")
assert int(pev("cards.length")) == 14, pev("cards.length")
assert int(pev("sections.length")) == 14, pev("sections.length")

# 逐节：status 前 → exercise(i) → status 后，必须不同
res = []
for i in range(1, 15):
    before = str(pev(f"cards[{i-1}].status"))
    pev(f"exercise({i})")
    pump(8)
    after = str(pev(f"cards[{i-1}].status"))
    res.append({"i": i, "changed": before != after, "before": before[:70], "after": after[:70]})

# 主题：宿主 applyTheme 三象 → appPal.mode 随 page.pal.mode 变化
theme = []
for code in ["light", "deepspace", "dark"]:
    wev(f"host.applyTheme('{code}')")
    pump(30)
    hm = str(wev("host.themeMode"))
    pm = str(pev("appPal.mode"))
    theme.append({"host": code, "hostMode": hm, "appPalMode": pm, "synced": pm == code})

print(json.dumps({
    "component": pev("componentName"),
    "cards": int(pev("cards.length")),
    "all_status_changed": all(r["changed"] for r in res),
    "status_rows": res,
    "theme_sync": theme,
    "all_theme_synced": all(t["synced"] for t in theme),
}, ensure_ascii=False, indent=2))
