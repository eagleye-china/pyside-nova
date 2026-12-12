// examples/chip_demo/main.qml
// NovaChip · Quasar QChip Usage 1 节「唯一节内逐例真交互」标杆页（T110 手写，非生成物）。
// 规格：静态门禁要求 demo.json 的 sections 与 Usage 缓存逐字一致、DemoCard 数 = 节数，
//   本页恒 1 节 1 卡，因此 9 个官方例全部在唯一 DemoCard 内逐例真交互；
//   页级 snapshot(idx)/exercise(idx) 供门禁真机取证，演练按钮与各例按钮走同一路径。
// 事实源：quasarframework/quasar dev docs/src/examples/QChip/*.vue（9 份，逐字留档
//   output/_qchip_src/，9/9 字节 + git blob SHA-1 双校验吻合）；节标题逐字对齐
//   upstream/cache/usage-2.35.5/QChip.json（1 节 / 9 例，文件名与 example id 精确对应）。
// 受控语义（坑位 22）：NovaChip 的 clicked()/removed() 只发信号、不写自身状态，
//   selected 与 visible 均由宿主写回；本页逐例按此接线，不虚报组件内建 v-model。
// 如实标注：Quasar size 档 / square / icon-right / glossy / label / q-tooltip 本库无独立 prop，
//   分别以显式 height 档位、Rectangle.radius 几何等效、左侧 icon 几何字形、不虚报 glossy、
//   text、width+clip 截断等效；filled/outlined/dense/selected/clickable/removable/disable/tint
//   为真实公开契约。
// qmllint disable unqualified
import QtQuick
import Nova.Services
import Nova.Controls
import "../_kit"

Item {
    id: page
    property var pal: null
    readonly property string componentName: "NovaChip"
    readonly property var sections: ["Usage"]
    property var cards: []
    Component.onCompleted: page.cards = [c1]

    // ── 交互状态模型（受控：组件只发信号，宿主写回共享状态，坑位 22）──
    QtObject {
        id: st
        property int s1Step: 0            // 01 Basic
        property int s2Clicks: 0          // 02 Clickable（onClicked 计数）
        property int s3Step: 0            // 03 Dense
        property bool s4Truncate: true    // 04 LongLabel
        property int s4Removed: 0
        property bool s4Vanilla: true
        property bool s4Chocolate: true
        property bool s4Strawberry: true
        property bool s4Cookies: true
        property int s5Step: 0            // 05 Outline
        property int s6Step: 0            // 06 Removable
        property bool s6Icecream: true
        property bool s6Eclair: true
        property bool s6Cupcake: true
        property bool s6Gingerbread: true
        property int s7Step: 0            // 07 Selected
        property bool s7Icecream: false
        property bool s7Eclair: true
        property bool s7Cupcake: false
        property bool s7Gingerbread: false
        property int s8Step: 0            // 08 Sizes
        property int s9Step: 0            // 09 Square
        readonly property var tintOf: ["#5B6EF5", "#26A69A", "#EF6C00", "#EF5350", "#8E24AA"]
        readonly property var sizeOf: [26, 30, 34, 40, 46]
        readonly property var sizeName: ["xs", "sm", "md", "lg", "xl"]
        readonly property var iconOf: ["◆", "◇", "△", "▲"]
        readonly property var longLabels: [
            "I want vanilla flavoured ice cream",
            "I want chocolate flavoured ice cream",
            "I want strawberry flavoured ice cream",
            "I want cookies flavoured ice cream"
        ]
        readonly property string selection: [
            s7Icecream ? "Icecream" : "", s7Eclair ? "Eclair" : "",
            s7Cupcake ? "Cupcake" : "", s7Gingerbread ? "Gingerbread" : ""
        ].filter(function (v) { return v !== "" }).join(", ")
    }

    // ── 逐例真实交互函数：例内按钮与门禁 exercise 走同一条路径（不虚报）──
    function ex1() { st.s1Step++ }
    function ex2() { chip2a.clicked() }        // 真发信号，onClicked 写回 s2Clicks
    function ex3() { st.s3Step++ }
    function ex4() {
        st.s4Removed++
        st.s4Truncate = !st.s4Truncate
        st.s4Vanilla = true; st.s4Chocolate = true; st.s4Strawberry = true; st.s4Cookies = true
    }
    function ex5() { st.s5Step++ }
    function ex6() {
        st.s6Step++
        st.s6Icecream = true; st.s6Eclair = true; st.s6Cupcake = true; st.s6Gingerbread = true
    }
    function ex7() {
        st.s7Step++
        switch (st.s7Step % 4) {
        case 0: st.s7Icecream = !st.s7Icecream; break
        case 1: st.s7Eclair = !st.s7Eclair; break
        case 2: st.s7Cupcake = !st.s7Cupcake; break
        default: st.s7Gingerbread = !st.s7Gingerbread; break
        }
    }
    function ex8() { st.s8Step++ }
    function ex9() { st.s9Step++ }

    // ── 门禁取证钩子：唯一节「操作前 → 操作 → 操作后」必须有可观测变化 ──
    function snapshot(idx) {
        if (idx !== 1)
            return ""
        return "basic=" + st.s1Step + " clickable=" + st.s2Clicks + " dense=" + st.s3Step
             + " longLabel=" + st.s4Removed + "/" + st.s4Truncate
             + " outline=" + st.s5Step + " removable=" + st.s6Step
             + " selected=" + st.s7Step + "/" + st.selection
             + " sizes=" + st.s8Step + " square=" + st.s9Step
    }
    function exercise(idx) {
        if (idx !== 1)
            return snapshot(idx)
        page.ex1(); page.ex2(); page.ex3(); page.ex4(); page.ex5()
        page.ex6(); page.ex7(); page.ex8(); page.ex9()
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
                text: "唯一节内逐例：9 官方例（含 clicked/removed 信号受控写回与 selected 汇总）"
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
                note: "逐字对标 Quasar QChip Usage 的 9 例（Basic / Clickable / Dense / LongLabel / Outline / Removable / Selected / Sizes / Square）。本库 NovaChip 公开 text/icon/filled/outlined/dense/selected/tint/clickable/removable/disable 与 clicked()/removed() 信号；组件只发信号、selected 与 visible 由宿主写回（坑位 22）。无 size 枚举档/square/icon-right/glossy/label/q-tooltip，以显式 height 档、Rectangle.radius、左侧几何字形与 width+clip 截断等效，如实标注不虚报 1:1。"
                status: "① tint " + st.s1Step + " · ② 点击 " + st.s2Clicks + " · ③ dense " + (st.s3Step % 2 === 0)
                      + " · ④ 截断 " + st.s4Truncate + "/移除 " + st.s4Removed
                      + " · ⑤ outline " + st.s5Step + " · ⑥ 复位 " + st.s6Step
                      + " · ⑦ 选中 [" + st.selection + "] · ⑧ 档 " + st.sizeName[st.s8Step % 5]
                      + " · ⑨ square " + (st.s9Step % 2 === 0)
                Column {
                    width: parent.width
                    spacing: 12

                    // ① Basic.vue —— icon / color / filled / label / 头像集成
                    Column {
                        width: parent.width
                        spacing: 6
                        Text { width: parent.width; text: "① Basic.vue · icon / 具名色 / filled / label（label→text，icon→几何字形）"; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) }
                        Flow {
                            width: parent.width
                            spacing: NovaTheme.spacingS
                            NovaChip { text: "Add to calendar"; icon: st.iconOf[st.s1Step % 4]; dense: true }
                            NovaChip { text: "Bookmark"; icon: "◇"; dense: true }
                            NovaChip { text: "Set alarm"; icon: "△"; dense: true; filled: true; tint: st.tintOf[st.s1Step % 5] }
                            NovaChip { text: "Get directions"; icon: "▲"; dense: true }
                            NovaChip { text: "Star"; icon: "◆"; dense: true; filled: true; tint: st.tintOf[(st.s1Step + 2) % 5] }
                            NovaChip { text: "Emails"; icon: "50"; dense: true; tint: "#EF5350" }
                        }
                        NovaBtn { text: "轮换 icon / tint"; size: "sm"; onClicked: page.ex1() }
                    }

                    // ② Clickable.vue —— @click 真信号接线
                    Column {
                        width: parent.width
                        spacing: 6
                        Text { width: parent.width; text: "② Clickable.vue · @click → clicked() 真信号，宿主计数写回（非组件内建计数）"; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) }
                        Flow {
                            width: parent.width
                            spacing: NovaTheme.spacingS
                            NovaChip { id: chip2a; text: "Add to calendar"; icon: "◆"; clickable: true; dense: true; onClicked: st.s2Clicks++ }
                            NovaChip { text: "Bookmark"; icon: "◇"; clickable: true; dense: true; onClicked: st.s2Clicks++ }
                            NovaChip { text: "Bookmark"; icon: "◇"; clickable: true; dense: true; filled: true; tint: "#26A69A"; onClicked: st.s2Clicks++ }
                            NovaChip { text: "Set alarm"; icon: "△"; clickable: true; dense: true; filled: true; tint: "#EF5350"; onClicked: st.s2Clicks++ }
                            NovaChip { text: "Get directions"; icon: "▲"; clickable: true; dense: true; filled: true; tint: "#EF6C00"; onClicked: st.s2Clicks++ }
                        }
                        Flow {
                            width: parent.width
                            spacing: 6
                            NovaBtn { text: "触发一次 clicked()"; size: "sm"; onClicked: page.ex2() }
                            Text { text: "clicked 累计 " + st.s2Clicks; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted); anchors.verticalCenter: parent.verticalCenter }
                        }
                    }

                    // ③ Dense.vue —— dense 变体（_h 26 vs 34）
                    Column {
                        width: parent.width
                        spacing: 6
                        Text { width: parent.width; text: "③ Dense.vue · dense 真实公开属性（implicitHeight 26 ↔ 34）"; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) }
                        Flow {
                            width: parent.width
                            spacing: NovaTheme.spacingS
                            NovaChip { text: "Add to calendar"; icon: "◆"; dense: st.s3Step % 2 === 0 }
                            NovaChip { text: "Bookmark"; icon: "◇"; dense: st.s3Step % 2 === 0; filled: true; tint: "#5B6EF5" }
                            NovaChip { text: "Star"; icon: "◆"; dense: st.s3Step % 2 === 0; filled: true; tint: "#EF6C00" }
                            NovaChip { text: "Emails"; icon: "50"; dense: st.s3Step % 2 === 0; tint: "#EF5350" }
                        }
                        NovaBtn { text: "dense ↔ 常规"; size: "sm"; onClicked: page.ex3() }
                    }

                    // ④ LongLabel.vue —— removable + 受控 visible + truncate 等效
                    Column {
                        width: parent.width
                        spacing: 6
                        Text { width: parent.width; text: "④ LongLabel.vue · removable 发 removed() → 宿主写回 visible；截断以 width+clip 等效（无 q-tooltip）"; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) }
                        Flow {
                            width: parent.width
                            spacing: NovaTheme.spacingS
                            NovaChip {
                                width: st.s4Truncate ? 140 : 260; clip: true
                                text: st.longLabels[0]; icon: "◆"; removable: true; dense: true
                                visible: st.s4Vanilla
                                onRemoved: { st.s4Removed++; st.s4Vanilla = false }
                            }
                            NovaChip {
                                width: st.s4Truncate ? 140 : 260; clip: true
                                text: st.longLabels[1]; icon: "◆"; removable: true; dense: true
                                visible: st.s4Chocolate
                                onRemoved: { st.s4Removed++; st.s4Chocolate = false }
                            }
                            NovaChip {
                                width: st.s4Truncate ? 140 : 260; clip: true
                                text: st.longLabels[2]; icon: "◆"; removable: true; dense: true
                                visible: st.s4Strawberry
                                onRemoved: { st.s4Removed++; st.s4Strawberry = false }
                            }
                            NovaChip {
                                width: st.s4Truncate ? 140 : 260; clip: true
                                text: st.longLabels[3]; icon: "◆"; removable: true; dense: true
                                visible: st.s4Cookies
                                onRemoved: { st.s4Removed++; st.s4Cookies = false }
                            }
                        }
                        Flow {
                            width: parent.width
                            spacing: 6
                            NovaBtn { text: "Reset + 切截断"; size: "sm"; onClicked: page.ex4() }
                            Text { text: "截断=" + st.s4Truncate + " · 移除 " + st.s4Removed; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted); anchors.verticalCenter: parent.verticalCenter }
                        }
                    }

                    // ⑤ Outline.vue —— outlined + square 等效
                    Column {
                        width: parent.width
                        spacing: 6
                        Text { width: parent.width; text: "⑤ Outline.vue · outlined 真实公开属性；square 以 Rectangle.radius 几何等效（无独立 prop / 无 icon-right）"; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) }
                        Flow {
                            width: parent.width
                            spacing: NovaTheme.spacingS
                            Repeater {
                                model: 5
                                NovaChip {
                                    required property int index
                                    text: [ "Add to calendar", "Bookmark", "Star", "Set alarm", "Get directions" ][index]
                                    icon: st.iconOf[index % 4]
                                    outlined: true
                                    dense: true
                                    radius: (index >= 3 && st.s5Step % 2 === 0) ? 4 : height / 2
                                    tint: st.tintOf[(st.s5Step + index) % 5]
                                }
                            }
                        }
                        NovaBtn { text: "轮换 tint / square 态"; size: "sm"; onClicked: page.ex5() }
                    }

                    // ⑥ Removable.vue —— v-model 等效：removed() → visible 写回 + Reset + disable
                    Column {
                        width: parent.width
                        spacing: 6
                        Text { width: parent.width; text: "⑥ Removable.vue · v-model 等效（removed() → visible 写回）+ disable 一例 + Reset"; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) }
                        Flow {
                            width: parent.width
                            spacing: NovaTheme.spacingS
                            NovaChip { text: "Ice cream"; icon: "◆"; removable: true; dense: true; visible: st.s6Icecream; onRemoved: { st.s6Step++; st.s6Icecream = false } }
                            NovaChip { text: "Eclair"; icon: "◆"; removable: true; dense: true; visible: st.s6Eclair; onRemoved: { st.s6Step++; st.s6Eclair = false } }
                            NovaChip { text: "Cupcake"; icon: "◆"; removable: true; dense: true; visible: st.s6Cupcake; onRemoved: { st.s6Step++; st.s6Cupcake = false } }
                            NovaChip { text: "Gingerbread (disable)"; icon: "◆"; removable: true; disable: true; dense: true; visible: st.s6Gingerbread; onRemoved: { st.s6Step++; st.s6Gingerbread = false } }
                        }
                        NovaBtn { text: "Reset 四例"; size: "sm"; onClicked: page.ex6() }
                    }

                    // ⑦ Selected.vue —— v-model:selected 等效 + Your pick 汇总
                    Column {
                        width: parent.width
                        spacing: 6
                        Text { width: parent.width; text: "⑦ Selected.vue · selected 真实公开属性，clicked() → 宿主写回；Your pick 实时汇总"; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) }
                        Flow {
                            width: parent.width
                            spacing: NovaTheme.spacingS
                            NovaChip { text: "Ice cream"; icon: "◆"; dense: true; selected: st.s7Icecream; clickable: true; onClicked: st.s7Icecream = !st.s7Icecream }
                            NovaChip { text: "Eclair"; icon: "◆"; dense: true; selected: st.s7Eclair; clickable: true; onClicked: st.s7Eclair = !st.s7Eclair }
                            NovaChip { text: "Cupcake"; icon: "◆"; dense: true; selected: st.s7Cupcake; clickable: true; onClicked: st.s7Cupcake = !st.s7Cupcake }
                            NovaChip { text: "Gingerbread"; icon: "◆"; dense: true; selected: st.s7Gingerbread; clickable: true; onClicked: st.s7Gingerbread = !st.s7Gingerbread }
                        }
                        Flow {
                            width: parent.width
                            spacing: 6
                            NovaBtn { text: "轮换选中项"; size: "sm"; onClicked: page.ex7() }
                            Text { text: "Your pick: " + st.selection; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted); anchors.verticalCenter: parent.verticalCenter }
                        }
                    }

                    // ⑧ Sizes.vue —— size 档以显式 height 等效
                    Column {
                        width: parent.width
                        spacing: 6
                        Text { width: parent.width; text: "⑧ Sizes.vue · xs..xl（本库无 size 枚举档，以显式 height 像素数组 + dense 等效）"; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) }
                        Flow {
                            width: parent.width
                            spacing: NovaTheme.spacingS
                            Repeater {
                                model: st.sizeName
                                Column {
                                    required property int index
                                    required property string modelData
                                    spacing: 3
                                    NovaChip { text: "Bookmark " + modelData; icon: "◇"; height: st.sizeOf[index]; tint: (st.s8Step % 5 === index) ? "#EF5350" : "#5B6EF5" }
                                    Text { width: 110; text: modelData + " = " + st.sizeOf[index] + "px"; horizontalAlignment: Text.AlignHCenter; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) }
                                }
                            }
                        }
                        NovaBtn { text: "高亮下一档"; size: "sm"; onClicked: page.ex8() }
                    }

                    // ⑨ Square.vue —— square 以 radius 几何等效
                    Column {
                        width: parent.width
                        spacing: 6
                        Text { width: parent.width; text: "⑨ Square.vue · square（本库无独立 prop，Rectangle.radius 几何等效；glossy 如实标注缺失）"; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) }
                        Flow {
                            width: parent.width
                            spacing: NovaTheme.spacingS
                            NovaChip { text: "Add to calendar"; icon: "◆"; dense: true; radius: st.s9Step % 2 === 0 ? 4 : height / 2 }
                            NovaChip { text: "Bookmark"; icon: "◇"; dense: true; radius: st.s9Step % 2 === 0 ? 4 : height / 2; filled: true; tint: "#26A69A" }
                            NovaChip { text: "Set alarm"; icon: "△"; dense: true; radius: st.s9Step % 2 === 0 ? 4 : height / 2 }
                            NovaChip { text: "Emails"; icon: "50"; dense: true; radius: st.s9Step % 2 === 0 ? 4 : height / 2; tint: "#EF5350" }
                        }
                        NovaBtn { text: "square ↔ 圆角"; size: "sm"; onClicked: page.ex9() }
                    }
                }
            }

            Item { width: 1; height: 8 }
        }
    }
}
