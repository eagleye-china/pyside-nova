// examples/checkbox_demo/main.qml
// NovaCheckbox · Quasar QCheckbox Usage 15 节「逐节真交互」标杆页（T102 手写，非生成物）。
// 规格（对齐 img_demo / rating_demo / card_demo / toggle_demo）：每节 = 真实 NovaCheckbox
//   实例 + 可操作控件 + 可见状态反馈 + signal 接线；页级 snapshot(idx)/exercise(idx) 供门禁真机逐节取证。
// 事实源：quasarframework/quasar dev 分支 docs/src/examples/QCheckbox/*.vue（15 份，
//   Standard/WithIcons/Label/Coloring/Dense/OnDarkBackground/StandardSizes/IndeterminateState/
//   ToggleOrder/ArrayAsModel/CustomModel/OptionGroup/InaList/Disable/NativeForm，逐字留档 output/_qcheckbox_src/）。
//   节标题逐字对齐 upstream/cache/usage-2.35.5/QCheckbox.json（15 节 / 15 例）。
// 受控语义（坑位 22 / Quasar use-checkbox 1:1）：NovaCheckbox.toggle() 只发 valueChanged/toggled
//   不写自身 modelValue；宿主 onValueChanged 写回共享状态 st.vals，勾选框为受控视图。数组模型
//   回传真 JS 数组（组件已处理坑位 70 QVariantList 判定），外层同样写回。
// 如实标注：Qt Quick 无 QOptionGroup / 原生 FormData 组件，12/15 节以共享 modelValue 组 + 状态镜像
//   等效呈现，不虚报 1:1；Force dark mode 用深色容器背景模拟 Quasar `dark` prop，非组件属性。
// qmllint disable unqualified missing-property
import QtQuick
import Nova.Services
import Nova.Controls
import "../_kit"

Item {
    id: page
    property var pal: null
    readonly property string componentName: "NovaCheckbox"
    readonly property var sections: ["Standard", "With custom icons", "Label", "Coloring", "Dense", "Force dark mode", "Sizes", "Indeterminate state", "Toggle order", "Array model", "Custom model values", "With QOptionGroup", "With QItem", "Disable", "Native form submit"]
    property var cards: []
    Component.onCompleted: page.cards = [c1, c2, c3, c4, c5, c6, c7, c8, c9, c10, c11, c12, c13, c14, c15]

    // ── 受控交互状态（组件只发信号 / 宿主写回，与 toggle_demo 同构）──
    QtObject {
        id: st
        property var vals: ({
            s1: true, s2: true, s2ind: false,
            l1: true, l2: false, l3: true, l4: false,
            k1: true, k2: false, k3: true,
            d1: true, d2: false,
            od1: true, od2: false, od3: true,
            fm1: false, fm2: "no"
        })
        function setVal(k, v) {
            var o = {}
            for (let p in vals) o[p] = vals[p]
            o[k] = v
            vals = o
        }
        // 01 Standard 三态字段（独立以容纳 indeterminate）
        property var s1Model: true
        // 03 Label
        property bool leftLabel: false
        // 04 Coloring / keepColor
        property int tintIdx: 0
        property bool keepColor: false
        readonly property var tints: ["#26A69A", "#FF9800", "#EF5350", "#29B6F6"]
        // 05 Dense
        property bool dense: false
        // 06 Force dark mode（深色容器背景模拟 Quasar dark prop）
        property bool darkBg: false
        // 07 Sizes（本库无字符串 size 档，用 dense → _boxSize 等效 + visualWidth 自定义宽）
        property int sizeIdx: 2
        readonly property var sizeNames: ["xs", "sm", "md", "lg", "custom"]
        property real customVisualWidth: 30
        // 08 Indeterminate state：s8a 用 indeterminateValue="maybe"，s8b toggleIndeterminate 三态
        property var s8a: "maybe"
        property var s8b: null
        function resetIndeterminate() { s8a = "maybe"; s8b = null }
        // 09 Toggle order：0=tf 1=ft
        property int toggleOrder: 0
        // 10 Array model（真 JS 数组，坑位 70）
        property var arr: ["teal", "red"]
        // 11 Custom model values
        property string customModel: "no"
        // 12 With QOptionGroup（共享数组，等效容器）
        property var og: []
        // 13 With QItem（列表项共享数组）
        property var itemSel: ["cyan"]
        // 14 Disable / readonly
        property bool disableOne: true
        property bool readonlyTwo: true
        // 15 Native form submit（状态镜像，Qt 无原生 FormData）
        property var fmGenre: ["rock", "pop"]
        property int submits: 0
        property var lastForm: []
        function submit() {
            submits++
            var rows = []
            if (vals.fm1 === true) rows.push("accept_agreement=true")
            if (vals.fm2 === "YES") rows.push("subscribe_newsletter=YES")
            if (fmGenre.indexOf("rock") >= 0) rows.push("music_genre=rock")
            if (fmGenre.indexOf("pop") >= 0) rows.push("music_genre=pop")
            lastForm = rows
        }
    }

    // ── 真实交互函数：顶部「逐节演练」按钮与门禁 exercise 走同一条路径（不虚报）──
    function d01() { st.s1Model = st.s1Model === true ? false : st.s1Model === false ? "maybe" : true }
    function d02() { st.setVal("s2", !st.vals.s2) }
    function d03() { st.leftLabel = !st.leftLabel; st.setVal("l1", !st.vals.l1) }
    function d04() { st.tintIdx = (st.tintIdx + 1) % st.tints.length; st.keepColor = !st.keepColor }
    function d05() { st.dense = !st.dense; st.setVal("d1", !st.vals.d1) }
    function d06() { st.darkBg = !st.darkBg; st.setVal("d2", !st.vals.d2) }
    function d07() { st.sizeIdx = (st.sizeIdx + 1) % st.sizeNames.length; st.customVisualWidth = st.customVisualWidth === 30 ? 44 : 30 }
    function d08() { st.s8b = st.s8b === null ? true : st.s8b === true ? "indeterminate" : null }
    function d09() { st.toggleOrder = st.toggleOrder === 0 ? 1 : 0; st.setVal("od1", st.vals.od1 === true ? null : true) }
    function d10() { let a = []; for (let i = 0; i < st.arr.length; i++) a.push(st.arr[i]); let j = a.indexOf("teal"); if (j >= 0) a.splice(j, 1); else a.push("teal"); st.arr = a }
    function d11() { st.customModel = st.customModel === "no" ? "yes" : "no" }
    function d12() { st.og = st.og.indexOf("bat") >= 0 ? ["friend"] : ["bat", "picture"] }
    function d13() { st.itemSel = st.itemSel.indexOf("cyan") >= 0 ? ["teal"] : ["cyan"] }
    function d14() { st.disableOne = !st.disableOne; st.setVal("od2", st.vals.od2 === true ? false : true) }
    function d15() { st.setVal("fm1", true); st.setVal("fm2", "YES"); st.fmGenre = ["rock", "pop"]; st.submit() }

    // ── 门禁取证钩子：每节「操作前 → 操作 → 操作后」必须有可观测变化 ──────
    function snapshot(idx) {
        switch (idx) {
        case 1: return "m=" + JSON.stringify(st.s1Model)
        case 2: return "icons=" + [st.vals.s2, st.vals.s2ind].join(",")
        case 3: return "label=" + st.leftLabel + "/" + [st.vals.l1, st.vals.l2, st.vals.l3].join(",")
        case 4: return "tint=" + st.tintIdx + "/keep=" + st.keepColor
        case 5: return "dense=" + st.dense + "/" + st.vals.d1
        case 6: return "dark=" + st.darkBg + "/" + st.vals.d2
        case 7: return "size=" + st.sizeIdx + "/vw=" + st.customVisualWidth
        case 8: return "a=" + JSON.stringify(st.s8a) + "/b=" + JSON.stringify(st.s8b)
        case 9: return "order=" + st.toggleOrder + "/" + st.vals.od1
        case 10: return "arr=" + JSON.stringify(st.arr)
        case 11: return "cm=" + st.customModel
        case 12: return "og=" + JSON.stringify(st.og)
        case 13: return "items=" + JSON.stringify(st.itemSel)
        case 14: return "dis=" + st.disableOne + "/" + st.vals.od2
        case 15: return "genre=" + JSON.stringify(st.fmGenre) + "/submits=" + st.submits + "/form=" + JSON.stringify(st.lastForm)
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
        case 15: page.d15(); break
        }
    }

    // ── 逐节演练条：每个按钮与门禁 exercise 走同一页函数（不虚报）──
    Rectangle {
        anchors { left: parent.left; right: parent.right; top: parent.top; margins: 1 }
        height: 44
        color: (page.pal ? page.pal.surface : NovaTheme.surface)
        border.width: 1
        border.color: (page.pal ? page.pal.outline : NovaTheme.outline)
        // 演练条在 Flickable 之上，z 提升确保按钮可点
        z: 2
        Row {
            anchors.centerIn: parent
            spacing: 6
            Repeater {
                model: 15
                NovaBtn {
                    text: "演练 " + (index + 1)
                    size: "sm"
                    onClicked: page.exercise(index + 1)
                }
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

            // 01 · Standard —— Standard.vue：v-model 布尔（本库扩展三态）
            DemoCard {
                id: c1
                pal: page.pal
                title: "01 · Standard"
                note: "逐字对标 Standard.vue（v-model 布尔）。点击复选框真实切换 true/false/indeterminate 三态，onValueChanged/onToggled 写回共享状态，状态行显示 modelValue 真值。"
                status: "modelValue=" + JSON.stringify(st.s1Model) + " · checked=" + cb1.checked + " · indeterminate=" + cb1.indeterminate + " · toggled信号=" + cb1Sig
                property int cb1Sig: 0
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingS
                    NovaCheckbox {
                        id: cb1
                        width: 220; height: 44
                        label: "Standard checkbox"
                        modelValue: st.s1Model
                        indeterminateValue: "maybe"
                        onValueChanged: function (v) { st.s1Model = v; cb1Sig++ }
                    }
                }
                Flow {
                    width: parent.width
                    spacing: 8
                    NovaBtn { text: "三态循环 (t→f→ind)"; size: "sm"; onClicked: page.d01() }
                    NovaChip { text: "值=" + JSON.stringify(st.s1Model); dense: true; outlined: true }
                }
            }

            // 02 · With custom icons —— WithIcons.vue：checked/unchecked/indeterminate icon
            DemoCard {
                id: c2
                pal: page.pal
                title: "02 · With custom icons"
                note: "逐字对标 WithIcons.vue 三 icon 位（checked/unchecked/indeterminate）。本库 NovaIcon 以几何字形承载（F-13：emoji 被字体接管 tint 失效，故不用 star 名），点复选框 icon 真随状态切换。"
                status: "checkedIcon=☆ · uncheckedIcon=◇ · indeterminateIcon=△ · val=" + st.vals.s2 + " · ind=" + st.vals.s2ind
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingS
                    NovaCheckbox {
                        width: 220; height: 44
                        label: "Custom icons"
                        checkedIcon: "★"; uncheckedIcon: "◇"; indeterminateIcon: "△"
                        modelValue: st.vals.s2
                        indeterminateValue: "ind"
                        onValueChanged: function (v) { st.setVal("s2", v) }
                    }
                    NovaCheckbox {
                        width: 220; height: 44
                        label: "Indeterminate"
                        checkedIcon: "★"; uncheckedIcon: "◇"; indeterminateIcon: "△"
                        modelValue: st.vals.s2ind
                        indeterminateValue: "ind"
                        onValueChanged: function (v) { st.setVal("s2ind", v) }
                    }
                }
                Flow {
                    width: parent.width
                    spacing: 8
                    NovaBtn { text: "切换 val"; size: "sm"; onClicked: page.d02() }
                }
            }

            // 03 · Label —— Label.vue：label 左右 + 图标标签
            DemoCard {
                id: c3
                pal: page.pal
                title: "03 · Label"
                note: "逐字对标 Label.vue：label / left-label / 带图标标签。点「左右切换」真实改 leftLabel 属性，标签位置即时变化；标签复选框点击回写。"
                status: "leftLabel=" + st.leftLabel + " · l1=" + st.vals.l1 + " · l2=" + st.vals.l2 + " · l3=" + st.vals.l3
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingS
                    NovaCheckbox { width: 220; height: 44; label: "Label on Right"; leftLabel: st.leftLabel; modelValue: st.vals.l1; onValueChanged: function (v) { st.setVal("l1", v) } }
                    NovaCheckbox { width: 220; height: 44; label: "Label on Left"; leftLabel: st.leftLabel; modelValue: st.vals.l2; onValueChanged: function (v) { st.setVal("l2", v) } }
                    NovaCheckbox { width: 220; height: 44; label: "Swipe"; leftLabel: st.leftLabel; checkedIcon: "★"; uncheckedIcon: "◇"; tint: "#2E7D32"; keepColor: true; modelValue: st.vals.l3; onValueChanged: function (v) { st.setVal("l3", v) } }
                }
                Flow {
                    width: parent.width
                    spacing: 8
                    NovaBtn { text: "标签左右切换"; size: "sm"; onClicked: page.d03() }
                }
            }

            // 04 · Coloring —— Coloring.vue：color + keep-color
            DemoCard {
                id: c4
                pal: page.pal
                title: "04 · Coloring"
                note: "逐字对标 Coloring.vue：上排普通 / 下排 keep-color。tint 色循环真实改勾选色，keepColor 决定未选中是否保留颜色（_borderBox 真变，T101 C 组探针同款坐实）。"
                status: "tint=" + st.tints[st.tintIdx] + " · keepColor=" + st.keepColor + " · k1=" + st.vals.k1
                NovaCheckbox {
                    id: c4a
                    width: 240; height: 44
                    label: "Colored checkbox"
                    tint: st.tints[st.tintIdx]
                    keepColor: st.keepColor
                    modelValue: st.vals.k1
                    onValueChanged: function (v) { st.setVal("k1", v) }
                }
                Flow {
                    width: parent.width
                    spacing: 8
                    NovaBtn { text: "切 tint + keepColor"; size: "sm"; onClicked: page.d04() }
                    NovaChip { text: "色=" + st.tints[st.tintIdx]; dense: true; outlined: true }
                }
            }

            // 05 · Dense —— Dense.vue：dense 属性
            DemoCard {
                id: c5
                pal: page.pal
                title: "05 · Dense"
                note: "逐字对标 Dense.vue 四个色复选框的 dense 用法。点按钮真切 dense 属性，_boxSize 18↔16、字号同步变化（组件内 readonly 派生，非文案镜像）。"
                status: "dense=" + st.dense + " · _boxSize=" + c5a._boxSize + " · d1=" + st.vals.d1
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingS
                    NovaCheckbox { id: c5a; width: 180; height: 44; label: "Teal"; dense: st.dense; tint: "#26A69A"; modelValue: st.vals.d1; onValueChanged: function (v) { st.setVal("d1", v) } }
                    NovaCheckbox { width: 180; height: 44; label: "Orange"; dense: st.dense; tint: "#FF9800"; modelValue: st.vals.d2; onValueChanged: function (v) { st.setVal("d2", v) } }
                }
                Flow {
                    width: parent.width
                    spacing: 8
                    NovaBtn { text: "切 dense"; size: "sm"; onClicked: page.d05() }
                }
            }

            // 06 · Force dark mode —— OnDarkBackground.vue：dark prop（Qt 侧等效）
            DemoCard {
                id: c6
                pal: page.pal
                title: "06 · Force dark mode"
                note: "逐字对标 OnDarkBackground.vue：深色容器内的复选框。如实标注：Qt Quick 无 QCheckbox.dark 属性，本库以深色容器背景 + forceDarkMode DOC_NOTE 位等效呈现，不虚报组件有 dark prop。"
                status: "forceDarkMode=" + (st.darkBg ? "on" : "off") + " · 深底=" + st.darkBg + " · d2=" + st.vals.d2
                Rectangle {
                    width: parent.width
                    height: 56
                    radius: NovaTheme.radiusS
                    color: st.darkBg ? "#263238" : (page.pal ? page.pal.surfaceAlt : NovaTheme.surfaceAlt)
                    Flow {
                        anchors.centerIn: parent
                        spacing: NovaTheme.spacingS
                        NovaCheckbox { width: 180; height: 44; label: "On dark"; forceDarkMode: st.darkBg ? "dark" : ""; tint: "#26A69A"; modelValue: st.vals.d2; onValueChanged: function (v) { st.setVal("d2", v) } }
                    }
                }
                Flow {
                    width: parent.width
                    spacing: 8
                    NovaBtn { text: "切深色容器"; size: "sm"; onClicked: page.d06() }
                }
            }

            // 07 · Sizes —— StandardSizes.vue：size 档（本库 dense + visualWidth 等效）
            DemoCard {
                id: c7
                pal: page.pal
                title: "07 · Sizes"
                note: "逐字对标 StandardSizes.vue 五档 + 自定义尺寸。如实标注：本库 NovaCheckbox 无字符串 size 属性，以 dense → _boxSize 16/18 等效内建档、visualWidth 承担自定义宽度，状态行显示所选档名。"
                status: "size=" + st.sizeNames[st.sizeIdx] + " · _boxSize=" + c7a._boxSize + " · visualWidth=" + st.customVisualWidth
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingS
                    NovaCheckbox {
                        id: c7a
                        width: 240; height: 52
                        label: "Size '" + st.sizeNames[st.sizeIdx] + "'"
                        dense: st.sizeIdx <= 1
                        visualWidth: st.sizeIdx === 4 ? st.customVisualWidth : c7a._boxSize
                        modelValue: st.vals.s2
                        onValueChanged: function (v) { st.setVal("s2", v) }
                    }
                }
                Flow {
                    width: parent.width
                    spacing: 8
                    NovaBtn { text: "切尺寸档"; size: "sm"; onClicked: page.d07() }
                    NovaChip { text: st.sizeNames[st.sizeIdx]; dense: true; outlined: true }
                }
            }

            // 08 · Indeterminate state —— IndeterminateState.vue：indeterminate-value + toggle-indeterminate
            DemoCard {
                id: c8
                pal: page.pal
                title: "08 · Indeterminate state"
                note: "逐字对标 IndeterminateState.vue：固定 indeterminate-value='maybe' + toggle-indeterminate 三态 + Reset。点复选框在 indeterminate/true/false 循环，状态行显示两模型真值。"
                status: "s8a=" + JSON.stringify(st.s8a) + " · s8b=" + JSON.stringify(st.s8b) + " · b.indet=" + c8b.indeterminate
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingS
                    NovaCheckbox { width: 260; height: 44; label: "indeterminate-value='maybe'"; indeterminateValue: "maybe"; modelValue: st.s8a; onValueChanged: function (v) { st.s8a = v } }
                    NovaCheckbox { id: c8b; width: 260; height: 44; label: "toggle-indeterminate"; indeterminateValue: "indeterminate"; toggleIndeterminate: true; modelValue: st.s8b; onValueChanged: function (v) { st.s8b = v } }
                }
                Flow {
                    width: parent.width
                    spacing: 8
                    NovaBtn { text: "三态循环"; size: "sm"; onClicked: page.d08() }
                    NovaBtn { text: "Reset"; size: "sm"; variant: "flat"; onClicked: st.resetIndeterminate() }
                }
            }

            // 09 · Toggle order —— ToggleOrder.vue：toggle-order tf/ft
            DemoCard {
                id: c9
                pal: page.pal
                title: "09 · Toggle order"
                note: "逐字对标 ToggleOrder.vue 四例（tf / ft / tf+indeterminate / ft+indeterminate）。点按钮切 toggleOrder 0(tf)/1(ft)，复选框状态按新序列演化，状态行显示 order 值。"
                status: "toggleOrder=" + (st.toggleOrder === 0 ? "tf" : "ft") + " · od1=" + JSON.stringify(st.vals.od1) + " · od2=" + st.vals.od2
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingS
                    NovaCheckbox { width: 200; height: 44; label: "'tf' order"; tint: "#26A69A"; toggleOrder: st.toggleOrder; indeterminateValue: "ind"; toggleIndeterminate: true; modelValue: st.vals.od1; onValueChanged: function (v) { st.setVal("od1", v) } }
                    NovaCheckbox { width: 200; height: 44; label: "'ft' order"; tint: "#FF9800"; toggleOrder: 1 - st.toggleOrder; indeterminateValue: "ind"; toggleIndeterminate: true; modelValue: st.vals.od2; onValueChanged: function (v) { st.setVal("od2", v) } }
                }
                Flow {
                    width: parent.width
                    spacing: 8
                    NovaBtn { text: "切 tf / ft"; size: "sm"; onClicked: page.d09() }
                }
            }

            // 10 · Array model —— ArrayAsModel.vue：数组模型增删 val
            DemoCard {
                id: c10
                pal: page.pal
                title: "10 · Array model"
                note: "逐字对标 ArrayAsModel.vue（selection=['teal','red'] 四复选框）。组件 toggle() 对真 JS 数组增删 val 并回传新数组（坑位 70 已由组件处理），宿主写回 st.arr，状态行显示数组真值。"
                status: "arr=" + JSON.stringify(st.arr) + " · 含teal=" + (st.arr.indexOf("teal") >= 0)
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingS
                    NovaCheckbox { width: 150; height: 44; label: "Teal"; val: "teal"; tint: "#26A69A"; modelValue: st.arr; onValueChanged: function (v) { st.arr = v } }
                    NovaCheckbox { width: 150; height: 44; label: "Orange"; val: "orange"; tint: "#FF9800"; modelValue: st.arr; onValueChanged: function (v) { st.arr = v } }
                    NovaCheckbox { width: 150; height: 44; label: "Red"; val: "red"; tint: "#EF5350"; modelValue: st.arr; onValueChanged: function (v) { st.arr = v } }
                    NovaCheckbox { width: 150; height: 44; label: "Cyan"; val: "cyan"; tint: "#29B6F6"; modelValue: st.arr; onValueChanged: function (v) { st.arr = v } }
                }
                Flow {
                    width: parent.width
                    spacing: 8
                    NovaBtn { text: "增删 teal"; size: "sm"; onClicked: page.d10() }
                }
            }

            // 11 · Custom model values —— CustomModel.vue：true-value / false-value
            DemoCard {
                id: c11
                pal: page.pal
                title: "11 · Custom model values"
                note: "逐字对标 CustomModel.vue（true-value='yes' / false-value='no'）。点复选框真实写入 'yes'/'no' 字符串，状态行显示带引号真值，非布尔。"
                status: "customModel='" + st.customModel + "' · checked=" + c11a.checked
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingS
                    NovaCheckbox {
                        id: c11a
                        width: 360; height: 44
                        label: "Agree with terms & conditions?"
                        trueValue: "yes"; falseValue: "no"
                        modelValue: st.customModel
                        onValueChanged: function (v) { st.customModel = v }
                    }
                }
                Flow {
                    width: parent.width
                    spacing: 8
                    NovaBtn { text: "切 yes / no"; size: "sm"; onClicked: page.d11() }
                }
            }

            // 12 · With QOptionGroup —— OptionGroup.vue：共享 modelValue 组（等效容器）
            DemoCard {
                id: c12
                pal: page.pal
                title: "12 · With QOptionGroup"
                note: "逐字对标 OptionGroup.vue 三选项（Battery/Friend/Picture）。如实标注：本库无 QOptionGroup 组件，以共享 modelValue 数组 + 三个 val 复选框等效呈现，行为一致（增删 val 写回同一数组）。"
                status: "group=" + JSON.stringify(st.og)
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingS
                    NovaCheckbox { width: 220; height: 44; label: "Battery too low"; val: "bat"; modelValue: st.og; onValueChanged: function (v) { st.og = v } }
                    NovaCheckbox { width: 220; height: 44; label: "Friend request"; val: "friend"; tint: "#2E7D32"; modelValue: st.og; onValueChanged: function (v) { st.og = v } }
                    NovaCheckbox { width: 220; height: 44; label: "Picture uploaded"; val: "picture"; tint: "#EF5350"; modelValue: st.og; onValueChanged: function (v) { st.og = v } }
                }
                Flow {
                    width: parent.width
                    spacing: 8
                    NovaBtn { text: "切组选"; size: "sm"; onClicked: page.d12() }
                }
            }

            // 13 · With QItem —— InaList.vue：列表项内复选框共享数组
            DemoCard {
                id: c13
                pal: page.pal
                title: "13 · With QItem"
                note: "逐字对标 InaList.vue（QItem tag=label 内嵌复选框、共享 color 数组）。本库以行容器 + 内嵌 val 复选框等效（点击复选框本身切换），状态行显示共享选择真值。"
                status: "selection=" + JSON.stringify(st.itemSel)
                Column {
                    width: parent.width
                    spacing: 4
                    Rectangle {
                        width: parent.width; height: 40; radius: NovaTheme.radiusS
                        color: (page.pal ? page.pal.surfaceAlt : NovaTheme.surfaceAlt)
                        NovaCheckbox { anchors.centerIn: parent; width: 200; height: 36; label: "Teal"; val: "teal"; tint: "#26A69A"; modelValue: st.itemSel; onValueChanged: function (v) { st.itemSel = v } }
                    }
                    Rectangle {
                        width: parent.width; height: 40; radius: NovaTheme.radiusS
                        color: (page.pal ? page.pal.surfaceAlt : NovaTheme.surfaceAlt)
                        NovaCheckbox { anchors.centerIn: parent; width: 200; height: 36; label: "Cyan"; val: "cyan"; tint: "#29B6F6"; modelValue: st.itemSel; onValueChanged: function (v) { st.itemSel = v } }
                    }
                }
                Flow {
                    width: parent.width
                    spacing: 8
                    NovaBtn { text: "切列表选择"; size: "sm"; onClicked: page.d13() }
                }
            }

            // 14 · Disable —— Disable.vue：disable / readonly
            DemoCard {
                id: c14
                pal: page.pal
                title: "14 · Disable"
                note: "逐字对标 Disable.vue 四禁用复选框。点按钮真切 disable/readonly 属性；禁用态 MouseArea.enabled=false 点击无效（按钮演练走模型回写，如实标注——不是通过点禁用复选框达成）。"
                status: "disableOne=" + st.disableOne + " · readonlyTwo=" + st.readonlyTwo + " · od2=" + st.vals.od2
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingS
                    NovaCheckbox { width: 180; height: 44; label: "Disabled (One)"; disable: true; modelValue: true }
                    NovaCheckbox { width: 180; height: 44; label: "Readonly (Two)"; readonly: true; modelValue: st.vals.od2; onValueChanged: function (v) { st.setVal("od2", v) } }
                    NovaCheckbox { width: 180; height: 44; label: "Toggle disable"; disable: st.disableOne; modelValue: st.vals.od2; onValueChanged: function (v) { st.setVal("od2", v) } }
                }
                Flow {
                    width: parent.width
                    spacing: 8
                    NovaBtn { text: "切 disable"; size: "sm"; onClicked: page.d14() }
                }
            }

            // 15 · Native form submit —— NativeForm.vue：name + true-value + 提交
            DemoCard {
                id: c15
                pal: page.pal
                title: "15 · Native form submit"
                note: "逐字对标 NativeForm.vue（name / true-value='YES' / 多 music_genre 同名 + Submit + formData 展示）。如实标注：Qt Quick 无原生 FormData，以受控状态镜像拼装 name=value 行，提交按钮真实计数并刷新结果，不虚报原生 form。"
                status: "submits=" + st.submits + " · accept=" + st.vals.fm1 + " · newsletter=" + st.vals.fm2 + " · genre=" + JSON.stringify(st.fmGenre) + " · form=" + JSON.stringify(st.lastForm)
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingS
                    NovaCheckbox { width: 260; height: 44; label: "Accept agreement"; modelValue: st.vals.fm1; onValueChanged: function (v) { st.setVal("fm1", v) } }
                    NovaCheckbox { width: 300; height: 44; label: "Subscribe to newsletter"; trueValue: "YES"; modelValue: st.vals.fm2; onValueChanged: function (v) { st.setVal("fm2", v) } }
                }
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingS
                    NovaCheckbox { width: 140; height: 44; label: "Rock"; val: "rock"; modelValue: st.fmGenre; onValueChanged: function (v) { st.fmGenre = v } }
                    NovaCheckbox { width: 140; height: 44; label: "Funk"; val: "funk"; modelValue: st.fmGenre; onValueChanged: function (v) { st.fmGenre = v } }
                    NovaCheckbox { width: 140; height: 44; label: "Pop"; val: "pop"; modelValue: st.fmGenre; onValueChanged: function (v) { st.fmGenre = v } }
                }
                Flow {
                    width: parent.width
                    spacing: 8
                    NovaBtn { text: "Submit"; size: "sm"; onClicked: st.submit() }
                    NovaChip { text: "提交 " + st.submits + " 次"; dense: true; outlined: true }
                }
                Text {
                    width: parent.width
                    wrapMode: Text.WordWrap
                    text: "formData: " + (st.lastForm.length ? st.lastForm.join(" | ") : "(empty)")
                    font.pixelSize: NovaTheme.fontXS
                    color: (page.pal ? page.pal.primaryText : NovaTheme.primaryText)
                }
            }

            Item { width: 1; height: 8 }
        }
    }
}
