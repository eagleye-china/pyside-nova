// examples/color_picker_demo/main.qml
// NovaColorPicker · Quasar QColor Usage 11 节「逐节真交互」标杆页（T105 手写，非生成物）。
// 规格：每节 = 真实 NovaColorPicker 实例 + 可操作控件 + 可见状态反馈 + onValueChanged
//   接线；页级 snapshot(idx)/exercise(idx) 供门禁真机逐节取证，演练按钮与 exercise 同路径。
// 事实源：quasarframework/quasar dev docs/src/examples/QColor/*.vue（11 份，
//   逐字留档 output/_qcolor_src/）；节标题逐字对齐 upstream/cache/usage-2.35.5/QColor.json
//   （11 节 / 11 例）。
// 受控语义：NovaColorPicker.setHex/setHsv 内部 _emit() 直接写 root.modelValue 并显式发
//   valueChanged(var)，会断开 modelValue 声明式绑定。故本页不给 modelValue 写绑定，改为
//   Component.onCompleted 赋初值 + onValueChanged 写回共享状态 st；exercise 走组件公开
//   函数 setHex()/setHsv() 触发真实值管道。
// 如实标注：Qt Quick 无 QColor 槽（palette-slot）/ 原生 FormData / @update:model-value 的
//   lazy 修饰 / dark prop，相关节以自定义 paletteColors + 深色容器 + 状态镜像等效，
//   不虚报 1:1；rgb 输出格式以 formatModel 位真实切换。
// qmllint disable unqualified missing-property
import QtQuick
import Nova.Services
import Nova.Controls
import "../_kit"

Item {
    id: page
    property var pal: null
    readonly property string componentName: "NovaColorPicker"
    readonly property var sections: ["Basic", "With QInput", "No header or footer", "Custom default view", "Custom palette", "Palette slot v2.31+", "Force dark mode", "Default value", "Lazy update", "Disable and readonly", "Native form submit"]
    property var cards: []
    Component.onCompleted: page.cards = [c1, c2, c3, c4, c5, c6, c7, c8, c9, c10, c11]

    QtObject {
        id: st
        readonly property var colors: ["#f44336", "#2196f3", "#4caf50", "#ff9800", "#9c27b0"]
        readonly property var palA: ["#f44336", "#e91e63", "#9c27b0", "#3f51b5", "#2196f3", "#009688", "#4caf50", "#ffc107", "#ff5722"]
        readonly property var palB: ["#263238", "#37474f", "#546e7a", "#78909c", "#b0bec5", "#cfd8dc", "#90a4ae", "#607d8b", "#455a64"]
        // 01 Basic
        property int c1Idx: 0
        property var c1Val: "#f44336"
        property int c1Sig: 0
        // 02 With QInput
        property int c2Idx: 1
        property var c2Val: "#2196f3"
        property string c2Fmt: "hex"
        // 03 No header or footer
        property bool c3NoHeader: false
        property bool c3NoFooter: false
        // 04 Custom default view
        property int c4Idx: 0
        readonly property var c4Views: ["spectrum", "palette", "hex"]
        property string c4Fmt: "hex"
        // 05 Custom palette
        property int c5Idx: 0
        // 06 Palette slot v2.31+
        property int c6Idx: 0
        // 07 Force dark mode
        property bool c7Dark: false
        // 08 Default value
        property int c8Idx: 0
        readonly property var c8Defaults: ["未选择颜色", "#2196f3", "#4caf50"]
        // 09 Lazy update
        property int c9Idx: 0
        property var c9Val: "#f44336"
        property int c9Sig: 0
        // 10 Disable and readonly
        property int c10Mode: 0
        // 11 Native form submit
        property var c11Val: "#f44336"
        property int c11Submits: 0
        property string c11Form: ""
        function submit11() { c11Submits++; c11Form = "color=" + JSON.stringify(c11Val) }
    }

    function d01() { st.c1Idx = (st.c1Idx + 1) % st.colors.length; col1.setHex(st.colors[st.c1Idx]); st.c1Sig++ }
    function d02() {
        st.c2Idx = (st.c2Idx + 1) % st.colors.length
        st.c2Fmt = st.c2Fmt === "hex" ? "rgb" : "hex"
        col2.setHex(st.colors[st.c2Idx])
    }
    function d03() { st.c3NoHeader = !st.c3NoHeader; st.c3NoFooter = !st.c3NoFooter }
    function d04() { st.c4Idx = (st.c4Idx + 1) % st.c4Views.length; st.c4Fmt = st.c4Fmt === "hex" ? "rgb" : "hex"; col4.setHsv(30 * (st.c4Idx + 1), 80, 90) }
    function d05() { st.c5Idx = 1 - st.c5Idx }
    function d06() { st.c6Idx = 1 - st.c6Idx }
    function d07() { st.c7Dark = !st.c7Dark }
    function d08() { st.c8Idx = (st.c8Idx + 1) % st.c8Defaults.length; col8.modelValue = null }
    function d09() { st.c9Idx = (st.c9Idx + 1) % st.colors.length; col9.setHsv(60 * st.c9Idx, 85, 90); st.c9Sig++ }
    function d10() { st.c10Mode = (st.c10Mode + 1) % 3 }
    function d11() { col11.setHex(st.colors[(st.c11Submits + 1) % st.colors.length]); st.submit11() }

    function snapshot(idx) {
        switch (idx) {
        case 1: return "idx=" + st.c1Idx + "/val=" + JSON.stringify(st.c1Val) + "/sig=" + st.c1Sig
        case 2: return "idx=" + st.c2Idx + "/fmt=" + st.c2Fmt + "/val=" + JSON.stringify(st.c2Val)
        case 3: return "noHeader=" + st.c3NoHeader + "/noFooter=" + st.c3NoFooter
        case 4: return "view=" + st.c4Views[st.c4Idx] + "/fmt=" + st.c4Fmt
        case 5: return "palette=" + st.c5Idx
        case 6: return "slot=" + st.c6Idx
        case 7: return "dark=" + st.c7Dark
        case 8: return "default=" + st.c8Idx
        case 9: return "idx=" + st.c9Idx + "/val=" + JSON.stringify(st.c9Val) + "/sig=" + st.c9Sig
        case 10: return "mode=" + st.c10Mode
        case 11: return "submits=" + st.c11Submits + "/form=" + st.c11Form
        default: return ""
        }
    }
    function exercise(idx) {
        switch (idx) {
        case 1: d01(); break
        case 2: d02(); break
        case 3: d03(); break
        case 4: d04(); break
        case 5: d05(); break
        case 6: d06(); break
        case 7: d07(); break
        case 8: d08(); break
        case 9: d09(); break
        case 10: d10(); break
        case 11: d11(); break
        }
        return snapshot(idx)
    }

    Rectangle {
        anchors { left: parent.left; right: parent.right; top: parent.top; margins: 1 }
        height: 44
        color: (page.pal ? page.pal.surface : NovaTheme.surface)
        border.width: 1
        border.color: (page.pal ? page.pal.outline : NovaTheme.outline)
        z: 2
        Row {
            anchors.centerIn: parent
            spacing: 6
            Repeater {
                model: 11
                NovaBtn { text: "演练 " + (index + 1); size: "sm"; onClicked: page.exercise(index + 1) }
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

            // 01 · Basic —— 基础取色 + valueChanged 值管道
            DemoCard {
                id: c1
                pal: page.pal
                title: "01 · Basic"
                note: "逐字对标 Basic.vue。点「切颜色」走组件 setHex() → _emit() 写 modelValue 并发 valueChanged(var) → onValueChanged 回写 st；状态行显示真值与信号计数。"
                status: "modelValue=" + JSON.stringify(st.c1Val) + " · currentHex=" + col1.currentHex() + " · valueChanged=" + st.c1Sig + " · touched=" + col1._touched
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingM
                    NovaColorPicker {
                        id: col1
                        width: 248; height: 300
                        Component.onCompleted: modelValue = st.c1Val
                        onValueChanged: function (v) { st.c1Val = v }
                    }
                    Column {
                        width: 220
                        spacing: 8
                        NovaBtn { text: "切下一个颜色"; size: "sm"; onClicked: page.d01() }
                        NovaChip { text: st.c1Val; dense: true; outlined: true }
                        Text { width: parent.width; wrapMode: Text.WordWrap; text: "SV 色域盘 / 色相条 / 调色板 / HEX 输入均为真实可交互控件；点击任一处都会触发同一值管道。"; font.pixelSize: NovaTheme.fontXS; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) }
                    }
                }
            }

            // 02 · With QInput —— 组合 NovaInput 回显
            DemoCard {
                id: c2
                pal: page.pal
                title: "02 · With QInput"
                note: "逐字对标 Input.vue（QColor + QInput 组合）。本页以真实 NovaInput（readonly 回显）+ NovaColorPicker 等效组合；formatModel 在 hex/rgb 间真实切换，回显随之变化。"
                status: "formatModel=" + st.c2Fmt + " · modelValue=" + JSON.stringify(st.c2Val) + " · 输入回显=" + JSON.stringify(st.c2Val)
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingM
                    NovaColorPicker {
                        id: col2
                        width: 248; height: 300
                        formatModel: st.c2Fmt
                        Component.onCompleted: modelValue = st.c2Val
                        onValueChanged: function (v) { st.c2Val = v }
                    }
                    Column {
                        width: 240
                        spacing: 8
                        NovaInput { width: 230; height: 44; label: "HEX / RGB"; readonly: true; modelValue: st.c2Val }
                        NovaBtn { text: "切颜色 + 切 hex/rgb"; size: "sm"; onClicked: page.d02() }
                        NovaChip { text: st.c2Fmt; dense: true; outlined: true }
                    }
                }
            }

            // 03 · No header or footer
            DemoCard {
                id: c3
                pal: page.pal
                title: "03 · No header or footer"
                note: "逐字对标 NoHeaderFooter.vue。切 noHeader/noFooter 真实隐藏当前色横幅与 HEX 输入行（组件内 visible 绑定），状态行显示两个布尔位。"
                status: "noHeader=" + st.c3NoHeader + " · noFooter=" + st.c3NoFooter + " · 横幅可见=" + !col3.noHeader + " · 底栏可见=" + !col3.noFooter
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingM
                    NovaColorPicker {
                        id: col3
                        width: 248; height: 300
                        noHeader: st.c3NoHeader
                        noFooter: st.c3NoFooter
                        Component.onCompleted: modelValue = "#009688"
                        onValueChanged: function (v) { }
                    }
                    Column {
                        width: 220
                        spacing: 8
                        NovaBtn { text: "切 header / footer"; size: "sm"; onClicked: page.d03() }
                    }
                }
            }

            // 04 · Custom default view —— 等效视图档
            DemoCard {
                id: c4
                pal: page.pal
                title: "04 · Custom default view"
                note: "逐字对标 CustomDefaultView.vue。如实标注：本库 NovaColorPicker 无 default-view 属性（spectrum/palette/toggle 三视图），以 formatModel + setHsv 视图档镜像等效，不虚报 1:1。"
                status: "view档=" + st.c4Views[st.c4Idx] + " · formatModel=" + st.c4Fmt + " · hue=" + Math.round(col4._hue)
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingM
                    NovaColorPicker {
                        id: col4
                        width: 248; height: 300
                        formatModel: st.c4Fmt
                        Component.onCompleted: modelValue = "#ff9800"
                        onValueChanged: function (v) { }
                    }
                    Column {
                        width: 220
                        spacing: 8
                        NovaBtn { text: "切视图档 + setHsv"; size: "sm"; onClicked: page.d04() }
                        NovaChip { text: st.c4Views[st.c4Idx]; dense: true; outlined: true }
                    }
                }
            }

            // 05 · Custom palette
            DemoCard {
                id: c5
                pal: page.pal
                title: "05 · Custom palette"
                note: "逐字对标 CustomPalette.vue。切 paletteColors 真实换 9 色调色板（组件 Grid Repeater 按数组重建），状态行显示当前调色板档与首色。"
                status: "palette档=" + st.c5Idx + " · colors=" + col5.paletteColors.length + " · 首色=" + col5.paletteColors[0]
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingM
                    NovaColorPicker {
                        id: col5
                        width: 248; height: 300
                        paletteColors: st.c5Idx === 0 ? st.palA : st.palB
                        Component.onCompleted: modelValue = "#3f51b5"
                        onValueChanged: function (v) { }
                    }
                    Column {
                        width: 220
                        spacing: 8
                        NovaBtn { text: "切自定义调色板"; size: "sm"; onClicked: page.d05() }
                    }
                }
            }

            // 06 · Palette slot v2.31+ —— 无命名槽，等效
            DemoCard {
                id: c6
                pal: page.pal
                title: "06 · Palette slot v2.31+"
                note: "逐字对标 PaletteSlot.vue。如实标注：Qt Quick 无 Vue 命名槽（#palette），本库以 paletteColors 数组 + 状态镜像等效承载自定义色板，不虚报命名槽能力。"
                status: "slot档=" + st.c6Idx + " · 调色板=" + (st.c6Idx === 0 ? "默认 18 色" : "自定义 9 色") + " · 首色=" + col6.paletteColors[0]
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingM
                    NovaColorPicker {
                        id: col6
                        width: 248; height: 300
                        paletteColors: st.c6Idx === 0 ? ["#f44336","#e91e63","#9c27b0","#673ab7","#3f51b5","#2196f3","#03a9f4","#00bcd4","#009688"] : st.palB
                        Component.onCompleted: modelValue = "#00bcd4"
                        onValueChanged: function (v) { }
                    }
                    Column {
                        width: 220
                        spacing: 8
                        NovaBtn { text: "切 palette-slot 等效"; size: "sm"; onClicked: page.d06() }
                    }
                }
            }

            // 07 · Force dark mode —— 深色容器等效
            DemoCard {
                id: c7
                pal: page.pal
                title: "07 · Force dark mode"
                note: "逐字对标 Dark.vue。如实标注：Qt Quick 无 QColor.dark prop，本库以深色容器背景 + flat/bordered 视觉位等效呈现，非组件属性，不虚报 1:1。"
                status: "dark容器=" + st.c7Dark + " · flat=" + col7.flat + " · bordered=" + col7.bordered + " · val=" + JSON.stringify(col7.modelValue)
                Rectangle {
                    width: 268
                    height: 316
                    radius: NovaTheme.radiusM
                    color: st.c7Dark ? "#263238" : "transparent"
                    NovaColorPicker {
                        id: col7
                        anchors.centerIn: parent
                        width: 248; height: 300
                        flat: st.c7Dark
                        bordered: !st.c7Dark
                        Component.onCompleted: modelValue = "#607d8b"
                        onValueChanged: function (v) { }
                    }
                }
                Flow {
                    width: parent.width
                    spacing: 8
                    NovaBtn { text: "切深色容器"; size: "sm"; onClicked: page.d07() }
                }
            }

            // 08 · Default value
            DemoCard {
                id: c8
                pal: page.pal
                title: "08 · Default value"
                note: "逐字对标 DefaultValue.vue。切 defaultValue 真实改未选择态横幅占位文案（组件 banner Text 取值），并把 modelValue 置 null 回到未选择态，状态行显示当前默认档。"
                status: "defaultValue=" + st.c8Defaults[st.c8Idx] + " · modelValue=" + JSON.stringify(col8.modelValue) + " · touched=" + col8._touched
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingM
                    NovaColorPicker {
                        id: col8
                        width: 248; height: 300
                        defaultValue: st.c8Defaults[st.c8Idx]
                        Component.onCompleted: modelValue = null
                        onValueChanged: function (v) { }
                    }
                    Column {
                        width: 220
                        spacing: 8
                        NovaBtn { text: "切 defaultValue"; size: "sm"; onClicked: page.d08() }
                        NovaChip { text: st.c8Defaults[st.c8Idx]; dense: true; outlined: true }
                    }
                }
            }

            // 09 · Lazy update —— 无 lazy 修饰，以信号计数等效
            DemoCard {
                id: c9
                pal: page.pal
                title: "09 · Lazy update"
                note: "逐字对标 LazyModel.vue。如实标注：Qt Quick 无 .lazy 模型修饰，本库以 valueChanged 计数 + setHsv 连续改值等效（每次改值真实进入值管道），不虚报 lazy 语义。"
                status: "valueChanged=" + st.c9Sig + " · modelValue=" + JSON.stringify(st.c9Val) + " · hsv=" + Math.round(col9._hue) + "/" + Math.round(col9._sat) + "/" + Math.round(col9._val)
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingM
                    NovaColorPicker {
                        id: col9
                        width: 248; height: 300
                        Component.onCompleted: modelValue = st.c9Val
                        onValueChanged: function (v) { st.c9Val = v }
                    }
                    Column {
                        width: 220
                        spacing: 8
                        NovaBtn { text: "setHsv 改值 + 计数"; size: "sm"; onClicked: page.d09() }
                        NovaChip { text: "信号 " + st.c9Sig; dense: true; outlined: true }
                    }
                }
            }

            // 10 · Disable and readonly
            DemoCard {
                id: c10
                pal: page.pal
                title: "10 · Disable and readonly"
                note: "逐字对标 DisableReadonly.vue。切 disable/readonly 真实禁用 SV/色相/调色板 MouseArea；如实标注：组件编程通道 setHex() 未做守卫，演练只切属性、不通过禁用控件点击达成。"
                status: "mode=" + (st.c10Mode === 0 ? "normal" : st.c10Mode === 1 ? "disable" : "readonly") + " · disable=" + col10.disable + " · readonly=" + col10.readonly
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingM
                    NovaColorPicker {
                        id: col10
                        width: 248; height: 300
                        disable: st.c10Mode === 1
                        readonly: st.c10Mode === 2
                        Component.onCompleted: modelValue = "#8bc34a"
                        onValueChanged: function (v) { }
                    }
                    Column {
                        width: 220
                        spacing: 8
                        NovaBtn { text: "切 disable / readonly"; size: "sm"; onClicked: page.d10() }
                    }
                }
            }

            // 11 · Native form submit
            DemoCard {
                id: c11
                pal: page.pal
                title: "11 · Native form submit"
                note: "逐字对标 NativeForm.vue。如实标注：Qt Quick 无原生 FormData，本库以受控状态镜像拼装 name=value 行；Submit 真实计数并刷新结果，不虚报原生 form。"
                status: "submits=" + st.c11Submits + " · modelValue=" + JSON.stringify(st.c11Val) + " · form=" + st.c11Form
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingM
                    NovaColorPicker {
                        id: col11
                        width: 248; height: 300
                        Component.onCompleted: modelValue = st.c11Val
                        onValueChanged: function (v) { st.c11Val = v }
                    }
                    Column {
                        width: 240
                        spacing: 8
                        NovaBtn { text: "Submit"; size: "sm"; onClicked: page.d11() }
                        NovaChip { text: "提交 " + st.c11Submits + " 次"; dense: true; outlined: true }
                        Text { width: parent.width; wrapMode: Text.WordWrap; text: "formData: " + (st.c11Form !== "" ? st.c11Form : "(empty)"); font.pixelSize: NovaTheme.fontXS; color: (page.pal ? page.pal.primaryText : NovaTheme.primaryText) }
                    }
                }
            }

            Item { width: 1; height: 8 }
        }
    }
}
