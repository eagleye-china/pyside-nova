"""S-B1 / S-B4 契约验收：真机读取 NovaLayout view 网格与 NovaTheme 语义色板。"""
from __future__ import annotations

import os
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
os.environ["QT_QPA_PLATFORM"] = "offscreen"
os.environ.setdefault("QT_QPA_FONTDIR", "C:/Windows/Fonts")
sys.path.insert(0, str(ROOT / "src"))

from PySide6.QtCore import QUrl  # noqa: E402
from PySide6.QtGui import QGuiApplication  # noqa: E402
from PySide6.QtQml import QQmlEngine, QQmlComponent  # noqa: E402

app = QGuiApplication([])
engine = QQmlEngine()
engine.addImportPath(str(ROOT / "src/pyside_nova/qml"))
try:
    from pyside_orbit import init_orbit
    init_orbit(engine)
except Exception as exc:
    print("init_orbit skipped:", exc)

qml = b"""
import QtQuick
import Nova.Controls
import Nova.Services
NovaLayout {
    id: root
    width: 400
    height: 300
    NovaTransition {
        id: trans
        objectName: "trans"
        width: 10
        height: 10
        transitionShow: "slide-right"
        transitionHide: "jump-left"
    }
}
"""
comp = QQmlComponent(engine)
comp.setData(qml, QUrl("file:///probe_b_semantic.qml"))
obj = comp.create()
if obj is None:
    print("FAIL: component create:", comp.errorString())
    sys.exit(1)
app.processEvents()

fails = []


def check(label, got, want):
    ok = got == want
    print(("PASS " if ok else "FAIL ") + label + " = " + repr(got) + (" (want " + repr(want) + ")" if not ok else ""))
    if not ok:
        fails.append(label)


def set_view(v):
    obj.setProperty("view", v)
    app.processEvents()


from PySide6.QtQml import QQmlExpression, qmlContext  # noqa: E402
ctx = qmlContext(obj)


def ev(expr):
    e = QQmlExpression(ctx, obj, expr)
    v = e.evaluate()
    if e.hasError():
        return "ERR:" + str(e.errorToString())
    if isinstance(v, tuple):
        v = v[0]
    return v.toVariant() if hasattr(v, "toVariant") else v


# ── S-B4：3 段 × 3 字符网格解析 ──
set_view("hHh Lpr lff")
check("grid rows", ev("root._viewGrid.length"), 3)
check("grid cols", [ev("root._viewGrid[%d].length" % i) for i in range(3)], [3, 3, 3])
check("grid[0] chars", [ev("root._viewGrid[0][%d].ch" % j) for j in range(3)], ["h", "h", "h"])
check("grid[0][1] cover", ev("root._viewGrid[0][1].cover"), True)
check("grid[1] chars", [ev("root._viewGrid[1][%d].ch" % j) for j in range(3)], ["l", "p", "r"])
check("grid[2] chars", [ev("root._viewGrid[2][%d].ch" % j) for j in range(3)], ["l", "f", "f"])
check("hHh headerCovers", obj.property("_headerCoversDrawers"), True)
check("lff footerCovers", obj.property("_footerCoversDrawers"), False)
set_view("hhh lpr fff")
check("official default headerCovers", obj.property("_headerCoversDrawers"), False)
set_view("hHh lpR fFf")
check("official example footerCovers", obj.property("_footerCoversDrawers"), True)
set_view("LHh Lpr LFf")
check("LHh leftCoversHeader", obj.property("_leftCoversHeader"), True)
check("LFf leftCoversFooter", obj.property("_leftCoversFooter"), True)

# ── S-B1：语义色板 / 色阶派生 ──
def bg(expr):
    v = ev(expr)
    return str(v)


check("bg-primary", bg("String(NovaTheme.semanticBg('bg-primary'))"), "#3D78D0")
check("bg-grey-9", bg("String(NovaTheme.semanticBg('bg-grey-9'))"), "#212121")
check("bg-white", bg("String(NovaTheme.semanticBg('bg-white'))"), "#FFFFFF")
check("dark-page", bg("String(NovaTheme.semanticBg('dark-page'))"), "#1D1D1D")
check("text-white", bg("String(NovaTheme.semanticText('text-white'))"), "#FFFFFF")
check("text-dark", bg("String(NovaTheme.semanticText('text-dark'))"), "#1F2128")
derived = bg("String(NovaTheme.semanticBg('bg-purple-3'))")
check("bg-purple-3 derived (non-transparent)", derived not in ("transparent", "#00000000", ""), True)
print("     derived value:", derived)
check("unknown bg falls back", bg("String(NovaTheme.semanticBg('bg-not-a-color'))"), "transparent")

# ── S-B2：间距令牌 ──
check("spacingTokens.xl", ev("NovaTheme.spacingTokens.xl"), 32)
check("q-pa-md", ev("NovaTheme.spacingOf('q-pa-md')"), 16)
check("q-gutter-sm", ev("NovaTheme.spacingOf('q-gutter-sm')"), 8)
check("q-ma-none", ev("NovaTheme.spacingOf('q-ma-none')"), 0)
check("unknown spacing -> md", ev("NovaTheme.spacingOf('nope')"), 16)

# ── S-B3：成对过渡语义 ──
check("transitionShow", ev("trans.transitionShow"), "slide-right")
check("transitionHide", ev("trans.transitionHide"), "jump-left")
check("presetIn.xIn (slide-right)", ev("trans._presetIn.xIn"), -1)
check("presetOut.pxOut (jump-left)", ev("trans._presetOut.pxOut"), -15)
check("preset preserved (fade)", ev("trans.preset.opacityIn"), 0)
check("axis", ev("trans.axis"), "y")

print()
print("RESULT:", "ALL PASS" if not fails else "FAIL " + str(fails))
sys.exit(1 if fails else 0)
