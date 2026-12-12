// examples/badge_demo/main.qml
// NovaBadge · Quasar QBadge Usage 1 节「唯一节内逐例真交互」标杆页（T109 手写，非生成物）。
// 规格：静态门禁要求 demo.json 的 sections 与 Usage 缓存逐字一致、DemoCard 数 = 节数，
//   本页恒 1 节 1 卡，因此 7 个官方例全部在唯一 DemoCard 内逐例真交互；
//   页级 snapshot(idx)/exercise(idx) 供门禁真机取证，演练按钮与各例按钮走同一路径。
// 事实源：quasarframework/quasar dev docs/src/examples/QBadge/*.vue（7 份，逐字留档
//   output/_qbadge_src/，7/7 字节 + git blob SHA-1 双校验吻合）；节标题逐字对齐
//   upstream/cache/usage-2.35.5/QBadge.json（1 节 / 7 例，文件名与 example id 精确对应）。
// 如实标注：Quasar align / outline / transparent / rounded / label / icon 本库无独立 prop，
//   分别以宿主内 y（或 offsetY）、color+border 几何等效、opacity、恒圆 radius、text、
//   几何字形或默认槽等效；floating / offsetX / offsetY / tint / textColor 为真实公开属性。
// qmllint disable unqualified
import QtQuick
import Nova.Services
import Nova.Controls
import "../_kit"

Item {
    id: page
    property var pal: null
    readonly property string componentName: "NovaBadge"
    readonly property var sections: ["Usage"]
    property var cards: []
    Component.onCompleted: page.cards = [c1]

    // ── 交互状态模型（受控：组件无信号，宿主写回共享状态，坑位 22）──
    QtObject {
        id: st
        property int s1Step: 0            // 01 Align
        property int s2Step: 0            // 02 Basic
        property int s3Step: 0            // 03 Floating
        property int s4Step: 0            // 04 Indicators
        property int s5Step: 0            // 05 Outline
        property int s6Step: 0            // 06 Rounded
        property int s7Step: 0            // 07 Transparent
        readonly property var alignOf: ["top", "middle", "bottom"]
        readonly property var tintOf: ["#5B6EF5", "#26A69A", "#EF6C00", "#EF5350", "#8E24AA"]
        readonly property var labelOf: ["1", "999+", "Round"]
        readonly property var opacityOf: [1.0, 0.7, 0.45]
    }

    // ── 逐例真实交互函数：例内按钮与门禁 exercise 走同一条路径（不虚报）──
    function ex1() { st.s1Step++ }
    function ex2() { st.s2Step++ }
    function ex3() { st.s3Step++ }
    function ex4() { st.s4Step++ }
    function ex5() { st.s5Step++ }
    function ex6() { st.s6Step++ }
    function ex7() { st.s7Step++ }

    // ── 门禁取证钩子：唯一节「操作前 → 操作 → 操作后」必须有可观测变化 ──
    function snapshot(idx) {
        if (idx !== 1)
            return ""
        return "align=" + st.s1Step + "/" + st.alignOf[st.s1Step % 3]
             + " basic=" + st.s2Step + " floating=" + st.s3Step
             + " indicators=" + st.s4Step + " outline=" + st.s5Step
             + " rounded=" + st.s6Step + "/" + st.labelOf[st.s6Step % 3]
             + " transparent=" + st.s7Step + "/" + st.opacityOf[st.s7Step % 3]
    }
    function exercise(idx) {
        if (idx !== 1)
            return snapshot(idx)
        page.ex1(); page.ex2(); page.ex3(); page.ex4()
        page.ex5(); page.ex6(); page.ex7()
        return snapshot(idx)
    }

    // ── 演练条：1 节 = 1 个演练按钮，与 exercise(1) 同路径 ──
    Rectangle {
        anchors { left: parent.left; right: parent.right; top: parent.top; margins: 1 }
        height: 44
        color: (page.pal ? page.pal.surface : NovaTheme.surface)
        border.width: 1
        border.color: (page.pal ? page.pal.outline : NovaTheme.outline)
        z: 2
        Flow {
            anchors.centerIn: parent
            spacing: 8
            NovaBtn { text: "演练 1"; size: "sm"; onClicked: page.exercise(1) }
            Text {
                text: "唯一节内逐例：7 官方例（Align/Basic/Floating/Indicators/Outline/Rounded/Transparent）"
                font.pixelSize: NovaTheme.fontXS
                font.family: NovaTheme.fontFamily
                color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted)
                anchors.verticalCenter: parent.verticalCenter
            }
        }
    }

    Flickable {
        id: flick
        objectName: "demoFlick"
        anchors { left: parent.left; right: parent.right; top: parent.top; bottom: parent.bottom; topMargin: 46 }
        contentWidth: col.width
        contentHeight: col.height + 32
        clip: true
        flickableDirection: Flickable.VerticalFlick
        Column {
            id: col
            x: 16
            y: 16
            width: flick.width - 32
            spacing: 14
            DemoCard {
                id: c1
                pal: page.pal
                title: "01 · Usage"
                note: "逐字对标 Quasar QBadge Usage 的 7 例。本库 NovaBadge 公开 text/tint/textColor/offsetX/offsetY/floating 与只读 dot（text 空即红点），作为子项吸附父级右上角；无 align/outline/transparent/rounded/label/icon 独立 prop，以宿主内 y 定位、color+border、opacity、恒圆 radius、text、几何字形等效，如实标注不虚报 1:1。"
                status: "① align=" + st.alignOf[st.s1Step % 3] + " · ② 换色 " + st.s2Step
                      + " · ③ floating " + st.s3Step + " · ④ dot " + (st.s4Step % 2 === 0)
                      + " · ⑤ outline " + st.s5Step + " · ⑥ label=" + st.labelOf[st.s6Step % 3]
                      + " · ⑦ opacity=" + st.opacityOf[st.s7Step % 3]
                Column {
                    width: parent.width
                    spacing: 12

                    // ① Align.vue —— align=top/middle/bottom（宿主内 y 几何等效）
                    Column {
                        width: parent.width
                        spacing: 6
                        Text { width: parent.width; text: "① Align.vue · top / middle / bottom（本库无 align prop，宿主内 y 几何等效）"; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) }
                        Flow {
                            width: parent.width
                            spacing: NovaTheme.spacingL
                            Repeater {
                                model: st.alignOf
                                Row {
                                    required property int index
                                    required property string modelData
                                    spacing: 6
                                    Text { text: "Title"; font.pixelSize: NovaTheme.fontM; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textColor : NovaTheme.textColor); anchors.verticalCenter: parent.verticalCenter }
                                    Item {
                                        width: 104; height: 30
                                        NovaBadge {
                                            text: [ "cli v1.0.0", "app v1.0.0", "docs v1.0.0" ][index]
                                            anchors.right: undefined
                                            anchors.top: undefined
                                            y: [0, 8, 16][index]
                                            tint: (st.s1Step % 3 === index) ? "#EF5350" : "#5B6EF5"
                                            textColor: "#FFFFFF"
                                        }
                                    }
                                }
                            }
                        }
                        NovaBtn { text: "循环高亮 top→middle→bottom"; size: "sm"; onClicked: page.ex1() }
                    }

                    // ② Basic.vue —— 独立徽标 / 颜色 / label / icon / 文本内 / item 内
                    Column {
                        width: parent.width
                        spacing: 6
                        Text { width: parent.width; text: "② Basic.vue · 颜色 / label / 字形 icon / 文本内嵌（label→text，icon→几何字形）"; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) }
                        Flow {
                            width: parent.width
                            spacing: NovaTheme.spacingM
                            Item { width: 84; height: 24; NovaBadge { text: "#4D96F2"; tint: st.tintOf[st.s2Step % 5]; textColor: "#FFFFFF"; anchors.right: undefined; anchors.top: undefined } }
                            Item { width: 32; height: 24; NovaBadge { text: String(st.s2Step + 2); tint: "#EF6C00"; textColor: "#111111"; anchors.right: undefined; anchors.top: undefined } }
                            Item { width: 32; height: 24; NovaBadge { text: "◆"; tint: "#8E24AA"; textColor: "#FFFFFF"; anchors.right: undefined; anchors.top: undefined } }
                            Item { width: 52; height: 24; NovaBadge { text: "12 ◆"; tint: "#EF5350"; textColor: "#FFFFFF"; anchors.right: undefined; anchors.top: undefined } }
                            Row {
                                spacing: 6
                                Text { text: "Badge"; font.pixelSize: NovaTheme.fontM; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textColor : NovaTheme.textColor); anchors.verticalCenter: parent.verticalCenter }
                                Item { width: 64; height: 24; NovaBadge { text: "v1.0.0+"; tint: st.tintOf[(st.s2Step + 1) % 5]; textColor: "#FFFFFF"; anchors.right: undefined; anchors.top: undefined } }
                            }
                        }
                        NovaBtn { text: "轮换 5 组 tint + label 计数"; size: "sm"; onClicked: page.ex2() }
                    }

                    // ③ Floating.vue —— 按钮上浮动徽标（floating 真实 prop）
                    Column {
                        width: parent.width
                        spacing: 6
                        Text { width: parent.width; text: "③ Floating.vue · floating 真实公开属性（border.width 随之为 2）"; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) }
                        Flow {
                            width: parent.width
                            spacing: NovaTheme.spacingL
                            NovaBtn {
                                text: "Unread Mails"; size: "sm"; variant: "outlined"
                                NovaBadge { text: String(22 + st.s3Step); floating: true; tint: "#EF6C00"; textColor: "#FFFFFF" }
                            }
                            NovaBtn {
                                text: "✉"; size: "sm"; round: true
                                NovaBadge { text: "4"; floating: (st.s3Step % 2 === 0); tint: "#EF5350"; textColor: "#FFFFFF" }
                            }
                        }
                        NovaBtn { text: "浮动计数 +1 / 切换 floating"; size: "sm"; onClicked: page.ex3() }
                    }

                    // ④ Indicators.vue —— 圆点指示器（dot 只读派生：text === ""）
                    Column {
                        width: parent.width
                        spacing: 6
                        Text { width: parent.width; text: "④ Indicators.vue · 圆点指示器（dot = text === \"\"，只读派生）+ 按钮载体"; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) }
                        Flow {
                            width: parent.width
                            spacing: NovaTheme.spacingM
                            Repeater {
                                model: 3
                                Item {
                                    required property int index
                                    width: 24; height: 24
                                    NovaBadge {
                                        id: dotBadge
                                        text: (st.s4Step % 2 === 0) ? "" : String(index + 3)
                                        tint: st.tintOf[(st.s4Step + index) % 5]
                                        textColor: "#FFFFFF"
                                        anchors.right: undefined
                                        anchors.top: undefined
                                    }
                                }
                            }
                            NovaBtn {
                                text: "Notifications"; size: "sm"
                                NovaBadge { text: ""; floating: true; tint: "#EF5350" }
                            }
                            Row {
                                spacing: 6
                                Item { width: 24; height: 24; NovaBadge { text: ""; tint: "#5B6EF5"; anchors.right: undefined; anchors.top: undefined } }
                                Text { text: "Status"; font.pixelSize: NovaTheme.fontS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textColor : NovaTheme.textColor); anchors.verticalCenter: parent.verticalCenter }
                            }
                        }
                        NovaBtn { text: "dot ↔ 数值 / 轮换颜色"; size: "sm"; onClicked: page.ex4() }
                    }

                    // ⑤ Outline.vue —— outline 空心（color+border 几何等效，无 outline prop）
                    Column {
                        width: parent.width
                        spacing: 6
                        Text { width: parent.width; text: "⑤ Outline.vue · 空心徽标（本库无 outline prop，color: transparent + border 几何等效）"; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) }
                        Flow {
                            width: parent.width
                            spacing: NovaTheme.spacingM
                            Repeater {
                                model: 3
                                Item {
                                    required property int index
                                    width: 76; height: 24
                                    NovaBadge {
                                        text: "Outline"
                                        color: (st.s5Step % 2 === 0) ? "transparent" : st.tintOf[index]
                                        border.width: (st.s5Step % 2 === 0) ? 1.2 : 0
                                        border.color: st.tintOf[index]
                                        textColor: (st.s5Step % 2 === 0) ? st.tintOf[index] : "#FFFFFF"
                                        tint: st.tintOf[index]
                                        anchors.right: undefined
                                        anchors.top: undefined
                                    }
                                }
                            }
                            Row {
                                spacing: 6
                                Text { text: "Text"; font.pixelSize: NovaTheme.fontM; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textColor : NovaTheme.textColor); anchors.verticalCenter: parent.verticalCenter }
                                Item { width: 76; height: 24; NovaBadge { text: "v2.0.0"; color: "transparent"; border.width: 1.2; border.color: "#26A69A"; textColor: "#26A69A"; anchors.right: undefined; anchors.top: undefined } }
                            }
                        }
                        NovaBtn { text: "空心 ↔ 实心"; size: "sm"; onClicked: page.ex5() }
                    }

                    // ⑥ Rounded.vue —— 带 label 圆徽标（本库恒圆，无独立 rounded prop）
                    Column {
                        width: parent.width
                        spacing: 6
                        Text { width: parent.width; text: "⑥ Rounded.vue · 圆徽标（本库 radius = height/2 恒圆，如实标注无独立 rounded prop）"; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) }
                        Flow {
                            width: parent.width
                            spacing: NovaTheme.spacingM
                            Repeater {
                                model: 3
                                Item {
                                    required property int index
                                    width: 64; height: 24
                                    NovaBadge {
                                        text: st.labelOf[(st.s6Step + index) % 3]
                                        tint: st.tintOf[(st.s6Step + index) % 5]
                                        textColor: "#FFFFFF"
                                        anchors.right: undefined
                                        anchors.top: undefined
                                    }
                                }
                            }
                        }
                        NovaBtn { text: "轮换 1 / 999+ / Round"; size: "sm"; onClicked: page.ex6() }
                    }

                    // ⑦ Transparent.vue —— 半透明（opacity 等效，无 transparent prop）
                    Column {
                        width: parent.width
                        spacing: 6
                        Text { width: parent.width; text: "⑦ Transparent.vue · 半透明（本库无 transparent prop，Item.opacity 等效）"; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) }
                        Flow {
                            width: parent.width
                            spacing: NovaTheme.spacingL
                            NovaBtn {
                                text: "Unread Mails"; size: "sm"; variant: "outlined"
                                NovaBadge { text: "∞"; floating: true; tint: "#EF6C00"; textColor: "#FFFFFF"; opacity: st.opacityOf[st.s7Step % 3] }
                            }
                            NovaBtn {
                                text: "✉"; size: "sm"; round: true; variant: "flat"
                                NovaBadge { text: "4"; floating: true; tint: "#EF5350"; textColor: "#FFFFFF"; opacity: st.opacityOf[(st.s7Step + 1) % 3] }
                            }
                            Row {
                                spacing: 6
                                Text { text: "Title"; font.pixelSize: NovaTheme.fontM; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textColor : NovaTheme.textColor); anchors.verticalCenter: parent.verticalCenter }
                                Item { width: 96; height: 24; NovaBadge { text: "app v3.0.0"; tint: "#EF6C00"; textColor: "#FFFFFF"; opacity: st.opacityOf[(st.s7Step + 2) % 3]; anchors.right: undefined; anchors.top: undefined } }
                            }
                        }
                        NovaBtn { text: "轮换 1.0 / 0.7 / 0.45"; size: "sm"; onClicked: page.ex7() }
                    }
                }
            }

            Item { width: 1; height: 8 }
        }
    }
}
