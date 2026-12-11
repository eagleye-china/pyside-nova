# examples/controls/toggle_demo/verify_offscreen.py
"""NovaToggle 专门画廊 · 离屏真机自检（非 pytest，供手工验收与 CI 复核）。

运行::

    QT_QPA_PLATFORM=offscreen python examples/controls/toggle_demo/verify_offscreen.py

验收口径：真实 QQmlApplicationEngine 加载 main.qml → 14 张卡片全在位 →
交互事件链（数组模型增删 / 三态循环 / 表单提交）→ 亮暗与滚动截图 → 0 条坏 Qt 消息。
视觉树取证走 childItems()（坑位 69）；QML 求值走 QQmlExpression。
"""
from __future__ import annotations

import os
import sys
from pathlib import Path

os.environ.setdefault("QT_QPA_PLATFORM", "offscreen")
os.environ.setdefault("QT_QPA_FONTDIR", "C:/Windows/Fonts")

from PySide6.QtCore import QEventLoop, QObject, QTimer, qInstallMessageHandler
from PySide6.QtGui import QGuiApplication
from PySide6.QtQml import QJSValue, QQmlApplicationEngine, QQmlExpression, qmlContext
from PySide6.QtQuick import QQuickItem, QQuickWindow
from shiboken6 import getCppPointer, wrapInstance

from pyside_orbit import init_orbit

DEMO_DIR = Path(__file__).resolve().parent
SHOT = Path(os.environ.get("NOVA_DEMO_SHOT", str(DEMO_DIR / "toggle_demo.png")))
SHOT_DARK = DEMO_DIR / "toggle_demo_dark.png"
SHOT_DEEP = DEMO_DIR / "toggle_demo_deepspace.png"
SHOT_SCROLL = DEMO_DIR / "toggle_demo_scroll.png"

MESSAGES: list[str] = []
BAD: list[str] = []
NOISE: list[str] = []

# offscreen 平台插件在 Windows 上查询视觉主题失败的说明性告警（QtQuick.Controls
# 的 ScrollBar 会触发）。含 "failed" 字样但属平台噪声，不是 QML / 产品错误，
# 单独归类、不计入坏消息；绝不伪装成「零消息」。
_PLATFORM_NOISE = ("OpenThemeData()", )


def _handler(msg_type, context, message):
    text = str(message)
    MESSAGES.append(text)
    if any(text.startswith(p) for p in _PLATFORM_NOISE):
        NOISE.append(text)
        return
    low = text.lower()
    if any(k in low for k in ("error", "failed", "cannot ", "undefined", "is not defined",
                              "referenceerror", "typeerror", "syntax error", "binding loop",
                              "cannot assign", "invalid property")):
        BAD.append(text)


def qeval(root: QObject, expr: str):
    """求值并统一转成 Python 原生值。

    QQmlExpression.evaluate() 返回的是 QJSValue；数组/字符串若直接返回，
    Python 侧不可迭代、与 str/bool 比较也会失真，故一律 toVariant()。
    """
    ctx = qmlContext(root)
    e = QQmlExpression(ctx, root, expr)
    value, undefined = e.evaluate()
    if e.hasError():
        raise RuntimeError(f"QQmlExpression 求值失败: {expr} -> {e.error().toString()}")
    if undefined:
        return None
    # PySide6 对标量（int/bool/str）已自动转成 Python 原生值，只有数组/对象
    # 仍是 QJSValue，故按类型分支，不能一刀切 toVariant()。
    if isinstance(value, QJSValue):
        return None if value.isUndefined() else value.toVariant()
    return value


def visual_stats(item: QQuickItem) -> dict:
    """坑位 69：Repeater delegate 是视觉子项，必须走 childItems()。"""
    counts: dict[str, int] = {}
    stack = [item]
    while stack:
        cur = stack.pop()
        for child in cur.childItems():
            cls = child.metaObject().className()
            counts[cls] = counts.get(cls, 0) + 1
            stack.append(child)
    return dict(sorted(counts.items()))


def main() -> int:
    qInstallMessageHandler(_handler)
    app = QGuiApplication(sys.argv)
    app.setApplicationName("nova-toggle-gallery-verify")

    engine = QQmlApplicationEngine()
    init_orbit(engine)  # Nova.* + Nova.Orbit.*（NovaSegmented 三象选择器真身在 orbit）
    engine.load(str(DEMO_DIR / "main.qml"))
    roots = engine.rootObjects()
    if not roots:
        print("FAIL: QML 未加载出根对象", file=sys.stderr)
        return 1
    root = roots[0]

    loop = QEventLoop()
    QTimer.singleShot(400, loop.quit)
    loop.exec()

    print("== 加载事实 ==")
    print("  roots        :", len(roots))
    titles = list(qeval(root, "gallery.titles"))
    cards = qeval(root, "gallery.cards.length")
    print("  章节数       :", len(titles), "| 卡片引用数:", cards)
    for i, t in enumerate(titles, 1):
        print(f"    {i:>2}. {t}")
    print("  窗口         :", qeval(root, "win.width"), "x", qeval(root, "win.height"))
    print("  isDark       :", qeval(root, "NovaTheme.isDark"))
    print("  交互计数     :", qeval(root, "st.clicks"))
    # 跨仓 Dogfooding：NovaSegmented 三象分段选择器（真身 pyside-orbit）已加载且受控值可用
    seg_opt = qeval(root, "st.themeOptions.length")
    seg_mode = qeval(root, "themeSegment.modelValue")
    print("  三象分段     :", f"options={seg_opt}", "| modelValue=", seg_mode)

    qwin = wrapInstance(getCppPointer(root)[0], QQuickWindow)
    content = root.contentItem() if isinstance(root, QQuickWindow) else qwin.contentItem()
    stats = visual_stats(content)
    print("  视觉树       :", {k: v for k, v in stats.items() if k in
                              ("QQuickText", "QQuickRectangle", "QQuickItem", "QQuickRow",
                               "QQuickColumn", "QQuickLoader")})

    # ── 默认态截图（亮色 · 顶部）──
    img = qwin.grabWindow()
    ok_img = img.save(str(SHOT))
    print("== 截图（亮色 · 顶部）==")
    print("  路径:", SHOT, "| 尺寸:", img.width(), "x", img.height(), "| 保存:", ok_img)

    # ── 交互事件链 ────────────────────────────────────────────
    print("== 交互事件链 ==")
    print("  初始 b1                 :", qeval(root, "st.fmt(st.vals.b1)"))
    qeval(root, "st.setVal('b1', false)")
    print("  setVal('b1', false) 后  :", qeval(root, "st.fmt(st.vals.b1)"))

    print("  初始 arr                :", qeval(root, "st.fmt(st.arr)"))
    qeval(root, "arrBlue.toggle()")
    print("  arrBlue.toggle() 后     :", qeval(root, "st.fmt(st.arr)"))
    qeval(root, "arrYellow.toggle()")
    print("  再 arrYellow.toggle() 后:", qeval(root, "st.fmt(st.arr)"))

    print("  keepOff.keepColor       :", qeval(root, "keepOff.keepColor"))
    print("  iconDifferent 三态图标  :", qeval(root, "iconDifferent.checkedIcon.length > 0 && iconDifferent.uncheckedIcon.length > 0"))

    print("  d2 初始                 :", qeval(root, "st.fmt(st.vals.d2)"))
    qeval(root, "indetB.toggle()")
    print("  indetB.toggle() 后      :", qeval(root, "st.fmt(st.vals.d2)"))
    qeval(root, "indetB.toggle()")
    print("  再 toggle() 后          :", qeval(root, "st.fmt(st.vals.d2)"))
    qeval(root, "st.resetIndet()")
    print("  Reset 后                :", qeval(root, "st.fmt(st.vals.d2)"))

    qeval(root, "st.submit()")
    print("  formData                :", qeval(root, "st.formData"))
    print("  交互计数（终）          :", qeval(root, "st.clicks"))
    # 在下面恢复初始展示态之前取证，避免把「恢复」误当成「交互没生效」
    arr_ok = qeval(root, "st.arr.indexOf('blue') >= 0")

    # ── 滚动态截图（卡片 08 附近）──
    qeval(root, "flick.contentY = gallery.cards[7].y - 8")
    QTimer.singleShot(250, loop.quit)
    loop.exec()
    img_scroll = qwin.grabWindow()
    ok_scroll = img_scroll.save(str(SHOT_SCROLL))
    print("== 截图（亮色 · 卡片 08 附近）==")
    print("  路径:", SHOT_SCROLL, "| contentY:", qeval(root, "flick.contentY"), "| 保存:", ok_scroll)

    # ── 暗色交互态 ────────────────────────────────────────────
    # 恢复初始展示态，避免把交互取证后的状态带进画廊截图
    qeval(root, "st.setVal('b1', true)")
    qeval(root, "st.arr = ['yellow', 'red']")
    qeval(root, "st.formData = '(未提交)'")
    # 走受控三象档而非直接 setDark：验证 NovaSegmented 状态管道驱动主题
    qeval(root, "st.applyTheme('dark')")
    qeval(root, "flick.contentY = 0")
    QTimer.singleShot(250, loop.quit)
    loop.exec()
    img_dark = qwin.grabWindow()
    ok_dark = img_dark.save(str(SHOT_DARK))
    print("== 截图（暗色 · 顶部）==")
    print("  路径:", SHOT_DARK, "| isDark:", qeval(root, "NovaTheme.isDark"), "| 保存:", ok_dark)

    # ── 深空交互态 + 三档色板互异取证 ─────────────────────────
    # 本画廊的深空不是暗色别名：应用色板 appPal 逐档取三套独立色值，
    # 库 NovaTheme 只经 setBrand/setDark 同步色相与明暗。此处硬断言三档
    # page/primary 互不相同，防止未来有人把 deepspace 偷懒映射回 dark。
    palette: dict[str, tuple[str, str]] = {}
    for code in ("light", "deepspace", "dark"):
        qeval(root, f"st.applyTheme('{code}')")
        palette[code] = (str(qeval(root, "String(appPal.page)")),
                         str(qeval(root, "String(appPal.primary)")))
    print("== 三象应用色板 ==")
    for code, (page, brand) in palette.items():
        print(f"  {code:<10} page={page} primary={brand}")
    # 亮/暗共用 NovaTheme 品牌蓝（明暗两面同品牌色，符合 forge facts），
    # 故只要求三档底色互异 + 深空品牌色（青光）独树一帜，不强求亮暗品牌色不同。
    trio_distinct = len({v[0] for v in palette.values()}) == 3
    deep_brand_unique = (palette["deepspace"][1] not in
                         (palette["light"][1], palette["dark"][1]))
    deep_not_dark = (palette["deepspace"] != palette["dark"])
    print("  三档底色互异:", trio_distinct, "| 深空品牌色独特:", deep_brand_unique,
          "| 深空≠暗色:", deep_not_dark)

    qeval(root, "st.applyTheme('deepspace')")
    QTimer.singleShot(250, loop.quit)
    loop.exec()
    img_deep = qwin.grabWindow()
    ok_deep = img_deep.save(str(SHOT_DEEP))
    print("== 截图（深空 · 顶部）==")
    print("  路径:", SHOT_DEEP, "| isDark:", qeval(root, "NovaTheme.isDark"), "| 保存:", ok_deep)
    qeval(root, "st.applyTheme('light')")
    seg_driven = (qeval(root, "themeSegment.modelValue") == "light")

    print("== Qt 消息 ==")
    print("  总消息:", len(MESSAGES), "| 平台噪声:", len(NOISE), "| 坏消息:", len(BAD))
    for m in BAD[:10]:
        print("   BAD:", m[:220])

    passed = (len(roots) == 1 and cards == 14 and len(titles) == 14
              and len(BAD) == 0 and ok_img and ok_dark and ok_deep and ok_scroll
              and arr_ok and seg_opt == 3 and seg_mode == "light" and seg_driven
              and trio_distinct and deep_brand_unique and deep_not_dark
              and qeval(root, "keepOff.keepColor") is True)
    print("== 结论 ==", "PASS" if passed else "FAIL")
    return 0 if passed else 1


if __name__ == "__main__":
    sys.exit(main())
