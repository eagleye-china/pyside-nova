# -*- coding: utf-8 -*-
"""T101: toggle_demo window->page 结构转换。逐字保留 14 节 DemoCard 原文，仅换外壳 + 取证钩子。"""
from pathlib import Path

p = Path("examples/controls/toggle_demo/main.qml")
t = p.read_text(encoding="utf-8")

# ── 提取原文块（按锚点，逐字不改）──
ico = t[t.index("    QtObject {\n        id: ico"):t.index("    // ── 演示状态")]
st = t[t.index("    QtObject {\n        id: st"):t.index("    // ── 三象应用色板")]
apppal = t[t.index("    QtObject {\n        id: appPal"):t.index("    // ── 画廊索引")]
cards = t[t.index("                        // ① Basic"):t.index("                        Item { width: 1; height: 8 }")]

# appPal.mode 绑定宿主注入的 pal.mode（宿主导三象，本地色板逐值同源跟随）
# 经 page.palMode 别名中转，避开 boards 内 page 键名造成的 id-shadow 警告
apppal = apppal.replace('property string mode: "light"',
                       'property string mode: page.palMode', 1)
assert 'property string mode: page.palMode' in apppal, "appPal mode bind failed"

header = '''// examples/controls/toggle_demo/main.qml
// NovaToggle · Quasar QToggle Usage 14 节「逐节真交互」标杆页（T101 手写，非生成物）。
// 规格（对齐 img_demo / rating_demo / card_demo）：每节 = 真实 NovaToggle 实例 + 可操作控件
//   + 可见状态反馈 + signal 接线；页级 snapshot(idx)/exercise(idx) 供门禁真机逐节取证。
// 事实源：upstream/cache/usage-2.35.5/QToggle.json（14 节 / 14 例），section 标题逐字对齐。
// 本页由 T96 window 深度页转 page 标杆结构：14 节交互原文逐字保留，剥离自带顶栏/导航/底栏，
//   主题改由 usage_host 宿主导（本地 appPal.mode 绑定宿主注入 page.pal.mode，逐值同源）。
// 如实标注：Qt Quick 无原生 form / FormData（objectName 对标 name、宿主序列化 formData 示意）、
//   NovaToggle 未开放组件级 dark / size 档位（局部深色容器 + keepColor / scale 近似），不虚报 1:1。
// qmllint disable unqualified missing-property
pragma ComponentBehavior: Bound
import QtQuick
import Nova.Services
import Nova.Controls

Item {
    id: page
    property var pal: null
    // 宿主注入 pal 的主题档；appPal.mode 绑定此别名避开 boards.page 键名的 id-shadow
    readonly property string palMode: (pal !== null && pal !== undefined) ? pal.mode : "light"
    readonly property string componentName: "NovaToggle"
    readonly property var sections: [
        "Basic", "With labels", "Keeping color", "With icons",
        "Custom model values", "Indeterminate state", "Toggle order", "Array model",
        "Dark design", "Disable", "Sizes", "With QOptionGroup", "With QItem",
        "Native form submit"
    ]
    property var cards: []
    Component.onCompleted: page.cards = [card1, card2, card3, card4, card5, card6, card7,
                                         card8, card9, card10, card11, card12, card13, card14]

'''

hooks = '''
    // ── 真实交互函数：顶部「逐节演练」按钮与门禁 exercise 走同一条路径（不虚报）──
    function d01() { st.setVal("b1", !st.vals.b1) }
    function d02() { st.setVal("l1", !st.vals.l1) }
    function d03() { st.setVal("k1", !st.vals.k1) }
    function d04() { st.setVal("i1", !st.vals.i1) }
    function d05() { st.setVal("c2", st.vals.c2 === "Agreed" ? "Disagree" : "Agreed") }
    function d06() { st.setVal("d1", st.vals.d1 === "maybe" ? true : "maybe") }
    function d07() { st.setVal("o1", st.vals.o1 === "indet" ? true : "indet") }
    function d08() { st.arr = (st.arr.indexOf("blue") >= 0) ? ["yellow", "red"] : ["blue", "yellow", "red"] }
    function d09() { st.setVal("dk1", !st.vals.dk1) }
    function d10() { st.setVal("ds3", !st.vals.ds3) }  // disable 节：演练走模型回写（toggle 本身不可点，如实标注）
    function d11() { st.sz = (st.sz.indexOf("lg") >= 0) ? ["sm"] : ["lg"] }
    function d12() { st.og = (st.og.indexOf("battery") >= 0) ? ["friend"] : ["battery", "picture"] }
    function d13() { st.setVal("it1", !st.vals.it1) }
    function d14() { st.setVal("fmMusic", !st.vals.fmMusic); st.submit() }

    // ── 门禁取证钩子：每节「操作前 → 操作 → 操作后」必须有可观测变化 ──────
    function snapshot(idx) {
        switch (idx) {
        case 1: return "b=" + [st.vals.b1,st.vals.b2,st.vals.b3,st.vals.b4,st.vals.b5,st.vals.b6].join(",")
        case 2: return "l=" + [st.vals.l1,st.vals.l2,st.vals.l3,st.vals.l4,st.vals.l5,st.vals.l6,st.vals.l7,st.vals.l8].join(",")
        case 3: return "k=" + [st.vals.k1,st.vals.k2,st.vals.k3,st.vals.k4].join(",")
        case 4: return "i=" + [st.vals.i1,st.vals.i2,st.vals.i3,st.vals.i4].join(",")
        case 5: return "c=" + st.fmt(st.vals.c1) + "," + st.fmt(st.vals.c2) + "," + st.fmt(st.vals.c3) + "," + st.fmt(st.vals.c4)
        case 6: return "d=" + st.fmt(st.vals.d1) + "," + st.fmt(st.vals.d2)
        case 7: return "o=" + [st.vals.o1,st.vals.o2,st.vals.o3,st.vals.o4].join(",")
        case 8: return "arr=" + st.fmt(st.arr)
        case 9: return "dk=" + [st.vals.dk1,st.vals.dk2,st.vals.dk3].join(",")
        case 10: return "ds=" + [st.vals.ds1,st.vals.ds2,st.vals.ds3].join(",")
        case 11: return "sz=" + st.fmt(st.sz)
        case 12: return "og=" + st.fmt(st.og)
        case 13: return "it=" + [st.vals.it1,st.vals.it2,st.vals.it3,st.vals.it4,st.vals.it5].join(",")
        case 14: return "fm=" + st.vals.fmMusic + "," + st.vals.fmLights + ";" + st.formData
        default: return ""
        }
    }
    function exercise(idx) {
        switch (idx) {
        case 1: page.d01(); break
        case 2: page.d02(); break
        case 3: page.d03(); break
        case 4: page.d04(); break
        case 5: page.d05(); break
        case 6: page.d06(); break
        case 7: page.d07(); break
        case 8: page.d08(); break
        case 9: page.d09(); break
        case 10: page.d10(); break
        case 11: page.d11(); break
        case 12: page.d12(); break
        case 13: page.d13(); break
        case 14: page.d14(); break
        }
    }

'''

toolbar = '''    // ── 逐节演练条：每个按钮与门禁 exercise 走同一页函数（不虚报）──
    Rectangle {
        anchors { left: parent.left; right: parent.right; top: parent.top; margins: 1 }
        height: 44
        color: (page.pal ? page.pal.surface : NovaTheme.surface)
        border.width: 1
        border.color: (page.pal ? page.pal.outline : NovaTheme.outline)
        Flickable {
            anchors.fill: parent
            anchors.margins: 6
            contentWidth: barRow.width
            clip: true
            Row {
                id: barRow
                spacing: 6
                Repeater {
                    model: 14
                    delegate: NovaBtn {
                        required property int index
                        text: "演练 " + (index + 1)
                        variant: "flat"
                        size: "sm"
                        dense: true
                        tint: (page.pal ? page.pal.primary : NovaTheme.primary)
                        onClicked: page.exercise(index + 1)
                    }
                }
            }
        }
    }

'''

body_open = '''    Flickable {
        id: flick
        objectName: "demoFlick"
        anchors {
            left: parent.left; right: parent.right
            top: parent.top; topMargin: 52
            bottom: parent.bottom
        }
        contentWidth: cardsCol.width
        contentHeight: cardsCol.height + 32
        clip: true
        flickableDirection: Flickable.VerticalFlick

        Column {
            id: cardsCol
            x: 16
            y: 8
            width: flick.width - 32
            spacing: 14

'''

body_close = '''            Item { width: 1; height: 8 }
        }
    }
}
'''

new = header + ico + st + apppal + hooks + toolbar + body_open + cards + body_close
p.write_text(new, encoding="utf-8")
print("written main.qml lines:", new.count("\n") + 1, "bytes:", len(new.encode("utf-8")))
print("DemoCard count:", new.count("DemoCard {"))
