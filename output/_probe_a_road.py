"""12-12 A 路铺开真机截图探针（一次性，非产品代码）。

逐页加载统一宿主 usage_host.qml，验证 DemoHarness 数据驱动的
snapshot/exercise 在真机上确实改变状态行，并留截图目检。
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
from PySide6.QtQuick import QQuickWindow  # noqa: E402
from pyside_orbit import init_orbit  # noqa: E402
import verify_usage_gallery as vg  # noqa: E402

app = QGuiApplication([])
items = vg.discover()
targets = [
    ("card_actions_demo", 6),   # 规范页（纯档位）
    ("loading_bar_demo", 5),    # 规范页 + effects 副作用
    ("app_demo", 4),            # 生成页（harness 零注入取证）
]


def ev(item, expr: str):
    e = QQmlExpression(qmlContext(item), item, expr)
    val, undef = e.evaluate()
    return "ERR:" + e.error().toString() if e.hasError() else (None if undef else val)


for name, n in targets:
    logs: list[str] = []
    qInstallMessageHandler(lambda m, c, msg, sink=logs: sink.append(str(msg)))
    engine = QQmlApplicationEngine()
    init_orbit(engine)
    engine.rootContext().setContextProperty(
        "demoCatalogJson", json.dumps(items, ensure_ascii=False))
    engine.rootContext().setContextProperty("initialDemo", name)
    icons = ROOT / "icons"
    if (icons / "mdi").is_dir():
        engine.rootContext().setContextProperty("novaIconLocalRoot", icons.as_uri())
    engine.load(str(vg.HOST))
    win = engine.rootObjects()[0]
    loader = win.findChild(QObject, "demoLoader")
    for _ in range(60):
        app.processEvents()
    item = loader.property("item")
    print(f"=== {name}: item={item is not None} logs={len(logs)}")
    before, after = [], []
    for i in range(1, n + 1):
        before.append(ev(item, f"snapshot({i})"))
        ev(item, f"exercise({i})")
        for _ in range(20):
            app.processEvents()
        after.append(ev(item, f"snapshot({i})"))
    time.sleep(0.3)
    for _ in range(40):
        app.processEvents()
    changed = sum(1 for a, b in zip(before, after) if str(a) != str(b))
    print(f"  exercised {changed}/{n} · before={before[:3]} · after={after[:3]}")
    shot = ROOT / "output" / f"_probe_a_road_{name}.png"
    print("  shot", shot.name, QQuickWindow.grabWindow(win).save(str(shot), "PNG"))
    if logs:
        print("  messages:", logs[:5])
