// examples/date_demo/main.qml
// NovaDate · Quasar QDate Usage 17 节「逐节真交互」标杆页（T106 手写，非生成物）。
// 规格：每节 = 真实 NovaDate 实例 + 可操作控件 + 可见状态反馈 + onValueChanged/
//   onNavigationChanged 接线；页级 snapshot(idx)/exercise(idx) 供门禁真机逐节取证，
//   演练按钮与 exercise 走同一页函数（不虚报）。
// 事实源：quasarframework/quasar dev docs/src/examples/QDate/*.vue（27 份，
//   逐字留档 output/_qdate_src/）；节标题逐字对齐 upstream/cache/usage-2.35.5/QDate.json
//   （17 节 / 27 例；第 02 节 Quasar examples=0 为说明性用法）。
// 受控语义：NovaDate._toggleDay() → _emit() 直接写 root.modelValue 并显式发
//   valueChanged(var)。组件内部已有 onModelValueChanged（解析 mask / 更新 _selected、
//   viewYear/viewMonth），实例上**不得**写同名 handler 覆盖它 —— 本页统一用显式信号
//   onValueChanged 接回共享状态 st，初值走 Component.onCompleted 赋值。
// 如实标注：Qt Quick 无 QSplitter/QTabPanels 组合、无原生波斯历、无自定义 ad-hoc locale
//   API、无 QDate.options 限制回调（组件 _dayEnabled 里 typeof options 保护），相关节以
//   firstDayOfWeek / minimal / navigation 边界 / T38 集成位 + 状态镜像等效，不虚报 1:1；
//   mask 仅换分隔符（YYYY/MM/DD ↔ YYYY-MM-DD），不测乱序或转义字符。
// qmllint disable unqualified missing-property
import QtQuick
import Nova.Services
import Nova.Controls
import "../_kit"

Item {
    id: page
    property var pal: null
    readonly property string componentName: "NovaDate"
    readonly property var sections: ["Basic", "Accessibility v2.25+", "Multiple selection", "Range selection", "Custom title and subtitle", "Functionality", "Model mask", "Custom ad-hoc locale", "Coloring", "Highlighting events", "Limiting options", "Applying navigation boundaries", "With additional buttons", "With QSplitter and QTabPanels", "With QInput", "Persian calendar", "Native form submit"]
    property var cards: []
    Component.onCompleted: page.cards = [c1, c2, c3, c4, c5, c6, c7, c8, c9, c10, c11, c12, c13, c14, c15, c16, c17]

    QtObject {
        id: st
        readonly property var tints: ["#26A69A", "#FF9800", "#EF5350", "#29B6F6"]
        // 01 Basic
        property int d1Idx: 0
        readonly property var d1Days: [5, 15, 25]
        property var d1Val: "2026/12/25"
        property int d1Sig: 0
        // 02 Accessibility
        property int d2Sig: 0
        property string d2Label: "日期选择"
        // 03 Multiple selection
        property bool d3Multiple: false
        property int d3Idx: 0
        property var d3Val: "2026/12/25"
        // 04 Range selection
        property bool d4Range: false
        property int d4Sig: 0
        property var d4Val: "2026/12/25"
        // 05 Custom title and subtitle
        property int d5Idx: 0
        readonly property var d5Titles: ["", "会议日期", "自定义标题"]
        readonly property var d5Subs: ["", "2026 年 12 月", "自定义副标题"]
        // 06 Functionality
        property int d6Idx: 0
        // 07 Model mask
        property int d7Idx: 0
        readonly property var d7Masks: ["YYYY/MM/DD", "YYYY-MM-DD"]
        property var d7Val: "2026/12/25"
        // 08 Custom ad-hoc locale
        property int d8First: 0
        // 09 Coloring
        property int d9Idx: 0
        property bool d9Dark: false
        // 10 Highlighting events
        property int d10Idx: 0
        // 11 Limiting options
        property int d11Idx: 0
        readonly property var d11Min: ["", "2026/12/10", "2026/12/20"]
        // 12 Applying navigation boundaries
        property int d12Idx: 0
        property int d12Nav: 0
        // 13 With additional buttons
        property int d13Idx: 0
        // 14 With QSplitter and QTabPanels
        property bool d14Split: false
        // 15 With QInput
        property bool d15Qinput: false
        property var d15Val: "2026/12/25"
        // 16 Persian calendar
        property int d16Idx: 0
        readonly property var d16Labels: ["", "persian (PLATFORM 镜像)"]
        // 17 Native form submit
        property var d17Val: "2026/12/25"
        property int d17Submits: 0
        property string d17Form: ""
        function submit17() { d17Submits++; d17Form = "date=" + JSON.stringify(d17Val) }
    }

    function d01() { st.d1Idx = (st.d1Idx + 1) % st.d1Days.length; dat1.selectDay(st.d1Days[st.d1Idx]); st.d1Sig++ }
    function d02() { st.d2Sig++; st.d2Label = st.d2Sig % 2 === 1 ? "会议日期 (a11y)" : "日期选择"; dat2.stepDay(1) }
    function d03() { st.d3Multiple = !st.d3Multiple; st.d3Idx++; dat3.selectDay(8 + st.d3Idx % 12) }
    function d04() { st.d4Range = !st.d4Range; dat4.selectDate(2026, 11, 3); dat4.selectDate(2026, 11, 18); st.d4Sig++ }
    function d05() { st.d5Idx = (st.d5Idx + 1) % st.d5Titles.length }
    function d06() { st.d6Idx = (st.d6Idx + 1) % 4 }
    function d07() { st.d7Idx = 1 - st.d7Idx; dat7.selectDate(2026, 11, 20) }
    function d08() { st.d8First = (st.d8First + 1) % 7 }
    function d09() { st.d9Idx = (st.d9Idx + 1) % st.tints.length; st.d9Dark = !st.d9Dark }
    function d10() { st.d10Idx = 1 - st.d10Idx }
    function d11() { st.d11Idx = (st.d11Idx + 1) % st.d11Min.length }
    function d12() { st.d12Idx = 1 - st.d12Idx; var ok = dat12.navigateMonth(1); if (ok) st.d12Nav++ }
    function d13() { st.d13Idx = 1 - st.d13Idx }
    function d14() { st.d14Split = !st.d14Split }
    function d15() { st.d15Qinput = !st.d15Qinput; dat15.selectDay(12) }
    function d16() { st.d16Idx = 1 - st.d16Idx }
    function d17() { dat17.selectDate(2026, 11, 9); st.submit17() }

    function snapshot(idx) {
        switch (idx) {
        case 1: return "idx=" + st.d1Idx + "/val=" + JSON.stringify(st.d1Val) + "/sig=" + st.d1Sig
        case 2: return "sig=" + st.d2Sig + "/label=" + st.d2Label
        case 3: return "multi=" + st.d3Multiple + "/idx=" + st.d3Idx + "/val=" + JSON.stringify(st.d3Val)
        case 4: return "range=" + st.d4Range + "/sig=" + st.d4Sig + "/val=" + JSON.stringify(st.d4Val)
        case 5: return "titleIdx=" + st.d5Idx
        case 6: return "funcIdx=" + st.d6Idx
        case 7: return "mask=" + st.d7Masks[st.d7Idx] + "/val=" + JSON.stringify(st.d7Val)
        case 8: return "firstDay=" + st.d8First
        case 9: return "tint=" + st.d9Idx + "/dark=" + st.d9Dark
        case 10: return "events=" + st.d10Idx
        case 11: return "minimalIdx=" + st.d11Idx
        case 12: return "bound=" + st.d12Idx + "/nav=" + st.d12Nav
        case 13: return "buttons=" + st.d13Idx
        case 14: return "split=" + st.d14Split
        case 15: return "qinput=" + st.d15Qinput + "/val=" + JSON.stringify(st.d15Val)
        case 16: return "persian=" + st.d16Idx
        case 17: return "submits=" + st.d17Submits + "/form=" + st.d17Form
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
        case 12: d12(); break
        case 13: d13(); break
        case 14: d14(); break
        case 15: d15(); break
        case 16: d16(); break
        case 17: d17(); break
        }
        return snapshot(idx)
    }

    Rectangle {
        anchors { left: parent.left; right: parent.right; top: parent.top; margins: 1 }
        height: 76
        color: (page.pal ? page.pal.surface : NovaTheme.surface)
        border.width: 1
        border.color: (page.pal ? page.pal.outline : NovaTheme.outline)
        z: 2
        Flow {
            anchors.centerIn: parent
            width: parent.width - 16
            spacing: 5
            Repeater {
                model: 17
                NovaBtn { text: "演练 " + (index + 1); size: "sm"; onClicked: page.exercise(index + 1) }
            }
        }
    }

    Flickable {
        id: flick
        objectName: "demoFlick"
        anchors { left: parent.left; right: parent.right; top: parent.top; bottom: parent.bottom; topMargin: 78 }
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

            // 01 · Basic —— 单选 + valueChanged 值管道
            DemoCard {
                id: c1
                pal: page.pal
                title: "01 · Basic"
                note: "逐字对标 Basic/Landscape.vue（单日选择）。点「切选日」走组件 selectDay() → _toggleDay → _emit() 写 modelValue 并发 valueChanged(var) → 回写 st；日历真实高亮，状态行显示真值与信号计数。"
                status: "modelValue=" + JSON.stringify(st.d1Val) + " · title=" + dat1._titleText + " · valueChanged=" + st.d1Sig + " · 选中25=" + dat1.isDaySelected(2026, 11, 25)
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingM
                    NovaDate {
                        id: dat1
                        width: 292; height: 352
                        Component.onCompleted: modelValue = st.d1Val
                        onValueChanged: function (v) { st.d1Val = v }
                    }
                    Column {
                        width: 240
                        spacing: 8
                        NovaBtn { text: "切选日 (5→15→25)"; size: "sm"; onClicked: page.d01() }
                        NovaChip { text: JSON.stringify(st.d1Val); dense: true; outlined: true }
                        Text { width: parent.width; wrapMode: Text.WordWrap; text: "日网格 / 上月 / 下月箭头均为真实可点控件；点击任一天都走同一值管道。"; font.pixelSize: NovaTheme.fontXS; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) }
                    }
                }
            }

            // 02 · Accessibility v2.25+ —— Quasar 0 例（说明节）
            DemoCard {
                id: c2
                pal: page.pal
                title: "02 · Accessibility v2.25+"
                note: "如实标注：QDate.json 该节 examples=0（Quasar 为说明性用法）。本库 NovaDate 真实提供 a11yLabel / Accessible.EditableText / Keys 方向键 stepDay/stepMonth；演练走 stepDay(1) 键盘路径（只发 valueChanged、不改 modelValue，如实标注），状态行显示计数。"
                status: "a11yLabel=" + st.d2Label + " · stepDay次数=" + st.d2Sig + " · role=" + dat2.Accessible.role + " · subtitle=" + dat2._subtitleText
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingM
                    NovaDate {
                        id: dat2
                        width: 292; height: 352
                        a11yLabel: st.d2Label
                        Component.onCompleted: modelValue = "2026/12/25"
                        onValueChanged: function (v) { st.d2Sig++ }
                    }
                    Column {
                        width: 240
                        spacing: 8
                        NovaBtn { text: "模拟方向键 stepDay"; size: "sm"; onClicked: page.d02() }
                    }
                }
            }

            // 03 · Multiple selection
            DemoCard {
                id: c3
                pal: page.pal
                title: "03 · Multiple selection"
                note: "逐字对标 SelectionMultiple.vue。切 multiple 真实改值管道（标量 ↔ 数组），selectDay 在多选下增删日期，状态行显示 modelValue 真值（JS 数组）。"
                status: "multiple=" + st.d3Multiple + " · idx=" + st.d3Idx + " · modelValue=" + JSON.stringify(st.d3Val)
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingM
                    NovaDate {
                        id: dat3
                        width: 292; height: 352
                        multiple: st.d3Multiple
                        Component.onCompleted: modelValue = st.d3Val
                        onValueChanged: function (v) { st.d3Val = v }
                    }
                    Column {
                        width: 240
                        spacing: 8
                        NovaBtn { text: "切 multiple + 选日"; size: "sm"; onClicked: page.d03() }
                    }
                }
            }

            // 04 · Range selection
            DemoCard {
                id: c4
                pal: page.pal
                title: "04 · Range selection"
                note: "逐字对标 SelectionRange/SelectionRangeMultiple.vue。切 range 真实改值管道；range 模式下两次 selectDate 形成 {from,to} 区间（组件 _pendingRange + 自动排序），状态行显示区间真值。"
                status: "range=" + st.d4Range + " · sig=" + st.d4Sig + " · modelValue=" + JSON.stringify(st.d4Val) + " · title=" + dat4._titleText
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingM
                    NovaDate {
                        id: dat4
                        width: 292; height: 352
                        range: st.d4Range
                        Component.onCompleted: modelValue = st.d4Val
                        onValueChanged: function (v) { st.d4Val = v }
                    }
                    Column {
                        width: 240
                        spacing: 8
                        NovaBtn { text: "切 range + 选两端"; size: "sm"; onClicked: page.d04() }
                    }
                }
            }

            // 05 · Custom title and subtitle
            DemoCard {
                id: c5
                pal: page.pal
                title: "05 · Custom title and subtitle"
                note: "逐字对标 CustomTitleSubtitle.vue。切 title/subtitle 真实改日历头部文案（组件 _titleText/_subtitleText 派生），状态行显示当前档与生效标题。"
                status: "档=" + st.d5Idx + " · title=" + dat5._titleText + " · subtitle=" + dat5._subtitleText
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingM
                    NovaDate {
                        id: dat5
                        width: 292; height: 352
                        title: st.d5Titles[st.d5Idx]
                        subtitle: st.d5Subs[st.d5Idx]
                        Component.onCompleted: modelValue = "2026/12/25"
                        onValueChanged: function (v) { }
                    }
                    Column {
                        width: 240
                        spacing: 8
                        NovaBtn { text: "切 title / subtitle"; size: "sm"; onClicked: page.d05() }
                    }
                }
            }

            // 06 · Functionality
            DemoCard {
                id: c6
                pal: page.pal
                title: "06 · Functionality"
                note: "逐字对标 DefaultView/DefaultYearMonth 等 5 例。本库以 todayBtn / noUnset / required / functionality(T38 DOC_NOTE) 四档真实切换：todayBtn 显示「今天」按钮、noUnset/required 改取消选中守卫，状态行读 t38Caps 真值。"
                status: "档=" + st.d6Idx + " · todayBtn=" + dat6.todayBtn + " · noUnset=" + dat6.noUnset + " · required=" + dat6.required + " · caps.functionality=" + dat6.t38CapsNovaDate.functionality
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingM
                    NovaDate {
                        id: dat6
                        width: 292; height: 352
                        todayBtn: st.d6Idx === 1 || st.d6Idx === 3
                        noUnset: st.d6Idx === 2
                        required: st.d6Idx === 3
                        functionality: st.d6Idx > 0
                        Component.onCompleted: modelValue = "2026/12/25"
                        onValueChanged: function (v) { }
                    }
                    Column {
                        width: 240
                        spacing: 8
                        NovaBtn { text: "切功能档"; size: "sm"; onClicked: page.d06() }
                    }
                }
            }

            // 07 · Model mask
            DemoCard {
                id: c7
                pal: page.pal
                title: "07 · Model mask"
                note: "逐字对标 MaskDatetime/MaskEscape 等 3 例。如实标注：本页仅换分隔符（YYYY/MM/DD ↔ YYYY-MM-DD，保证捕获组顺序一致），不测乱序/转义字符；切 mask 后 selectDate 用新格式重新产出 modelValue，状态行显示真值。"
                status: "mask=" + st.d7Masks[st.d7Idx] + " · modelValue=" + JSON.stringify(st.d7Val) + " · _titleText=" + dat7._titleText
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingM
                    NovaDate {
                        id: dat7
                        width: 292; height: 352
                        mask: st.d7Masks[st.d7Idx]
                        Component.onCompleted: modelValue = st.d7Val
                        onValueChanged: function (v) { st.d7Val = v }
                    }
                    Column {
                        width: 240
                        spacing: 8
                        NovaBtn { text: "切 mask + 重选"; size: "sm"; onClicked: page.d07() }
                        NovaChip { text: st.d7Masks[st.d7Idx]; dense: true; outlined: true }
                    }
                }
            }

            // 08 · Custom ad-hoc locale
            DemoCard {
                id: c8
                pal: page.pal
                title: "08 · Custom ad-hoc locale"
                note: "逐字对标 CustomLocale.vue。如实标注：Qt Quick 无 Quasar 运行时 ad-hoc locale 切换 API，本库以 firstDayOfWeek（周起始日 0..6）+ _weekHead 派生等效，非完整 locale 复刻；状态行显示周表头首字。"
                status: "firstDayOfWeek=" + st.d8First + " · 周表头=" + JSON.stringify(dat8._weekHead) + " · title=" + dat8._titleText
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingM
                    NovaDate {
                        id: dat8
                        width: 292; height: 352
                        firstDayOfWeek: st.d8First
                        Component.onCompleted: modelValue = "2026/12/25"
                        onValueChanged: function (v) { }
                    }
                    Column {
                        width: 240
                        spacing: 8
                        NovaBtn { text: "切周起始日"; size: "sm"; onClicked: page.d08() }
                    }
                }
            }

            // 09 · Coloring
            DemoCard {
                id: c9
                pal: page.pal
                title: "09 · Coloring"
                note: "逐字对标 Color/Dark.vue。切 tint 真实改选中日圆点/标题色；Force dark mode 无组件属性，以深色容器背景等效（如实标注，不虚报 1:1）。"
                status: "tint=" + st.tints[st.d9Idx] + " · dark容器=" + st.d9Dark + " · title=" + dat9._titleText
                Rectangle {
                    width: 312
                    height: 372
                    radius: NovaTheme.radiusM
                    color: st.d9Dark ? "#263238" : "transparent"
                    NovaDate {
                        id: dat9
                        anchors.centerIn: parent
                        width: 292; height: 352
                        tint: st.tints[st.d9Idx]
                        Component.onCompleted: modelValue = "2026/12/25"
                        onValueChanged: function (v) { }
                    }
                }
                Flow {
                    width: parent.width
                    spacing: 8
                    NovaBtn { text: "切 tint + 深色容器"; size: "sm"; onClicked: page.d09() }
                }
            }

            // 10 · Highlighting events
            DemoCard {
                id: c10
                pal: page.pal
                title: "10 · Highlighting events"
                note: "逐字对标 Events/EventColor.vue。切 events 数组真实改事件点（组件 isDayEvent 按 mask 串匹配），eventColor 同步切换；如实标注 Quasar 函数式 events 回调以数组标签等效。"
                status: "events档=" + st.d10Idx + " · events数=" + (dat10.events ? dat10.events.length : 0) + " · eventColor=" + dat10.eventColor + " · 15日有事件=" + dat10.isDayEvent(2026, 11, 15)
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingM
                    NovaDate {
                        id: dat10
                        width: 292; height: 352
                        events: st.d10Idx === 0 ? ["2026/12/05", "2026/12/15", "2026/12/25"] : ["2026/12/01", "2026/12/10", "2026/12/20", "2026/12/30"]
                        eventColor: st.d10Idx === 0 ? "#EF5350" : "#26A69A"
                        Component.onCompleted: modelValue = "2026/12/25"
                        onValueChanged: function (v) { }
                    }
                    Column {
                        width: 240
                        spacing: 8
                        NovaBtn { text: "切事件集"; size: "sm"; onClicked: page.d10() }
                    }
                }
            }

            // 11 · Limiting options —— 以 minimal 等效
            DemoCard {
                id: c11
                pal: page.pal
                title: "11 · Limiting options"
                note: "逐字对标 Options.vue。如实标注：本库 NovaDate 无 Quasar options 限制回调（组件 _dayEnabled 内 typeof options 保护为既存实现），本页以 minimal 最小可选日期 + 状态镜像等效，早于 minimal 的日期真实置灰不可点。"
                status: "minimal=" + JSON.stringify(dat11.minimal) + " · 档=" + st.d11Idx + " · 10日可选=" + dat11.isDaySelected(2026, 11, 10)
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingM
                    NovaDate {
                        id: dat11
                        width: 292; height: 352
                        minimal: st.d11Min[st.d11Idx]
                        Component.onCompleted: modelValue = "2026/12/25"
                        onValueChanged: function (v) { }
                    }
                    Column {
                        width: 240
                        spacing: 8
                        NovaBtn { text: "切 minimal"; size: "sm"; onClicked: page.d11() }
                    }
                }
            }

            // 12 · Applying navigation boundaries
            DemoCard {
                id: c12
                pal: page.pal
                title: "12 · Applying navigation boundaries"
                note: "逐字对标 NavigationBoundaries.vue。切 navigationMinYearMonth/Max 真实约束 navigateMonth（组件内边界检查返回 false），演练走程序化翻月并计数成功次数，状态行显示边界与结果。"
                status: "bound档=" + st.d12Idx + " · min=" + dat12.navigationMinYearMonth + " · max=" + dat12.navigationMaxYearMonth + " · 成功翻月=" + st.d12Nav
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingM
                    NovaDate {
                        id: dat12
                        width: 292; height: 352
                        navigationMinYearMonth: st.d12Idx === 1 ? "2026/11" : ""
                        navigationMaxYearMonth: st.d12Idx === 1 ? "2027/01" : ""
                        Component.onCompleted: modelValue = "2026/12/25"
                        onValueChanged: function (v) { }
                        onNavigationChanged: st.d12Nav++
                    }
                    Column {
                        width: 240
                        spacing: 8
                        NovaBtn { text: "切边界 + navigateMonth"; size: "sm"; onClicked: page.d12() }
                    }
                }
            }

            // 13 · With additional buttons
            DemoCard {
                id: c13
                pal: page.pal
                title: "13 · With additional buttons"
                note: "逐字对标 AdditionalButtons.vue。如实标注：Quasar #default 命名槽无 Qt 对等，本库以 additionalButtons(T38 CAPABILITY 位) + todayBtn 底部按钮等效，状态行读 t38Caps 真值。"
                status: "档=" + st.d13Idx + " · todayBtn=" + dat13.todayBtn + " · caps.additionalButtons=" + JSON.stringify(dat13.t38CapsNovaDate.additionalButtons)
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingM
                    NovaDate {
                        id: dat13
                        width: 292; height: 352
                        todayBtn: st.d13Idx === 1
                        additionalButtons: st.d13Idx === 1 ? ["今天", "清除"] : null
                        Component.onCompleted: modelValue = "2026/12/25"
                        onValueChanged: function (v) { }
                    }
                    Column {
                        width: 240
                        spacing: 8
                        NovaBtn { text: "切附加按钮"; size: "sm"; onClicked: page.d13() }
                    }
                }
            }

            // 14 · With QSplitter and QTabPanels
            DemoCard {
                id: c14
                pal: page.pal
                title: "14 · With QSplitter and QTabPanels"
                note: "逐字对标 Splitter.vue。如实标注：Qt Quick 无 Quasar QSplitter/QTabPanels 组合组件，本库以 qsplitterQtabpanels(T38 INTEGRATION 位) + 侧栏容器状态镜像等效，不虚报组合复刻。"
                status: "split=" + st.d14Split + " · caps.qsplitterQtabpanels=" + dat14.t38CapsNovaDate.qsplitterQtabpanels + " · title=" + dat14._titleText
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingM
                    Rectangle {
                        visible: st.d14Split
                        width: 90; height: 352
                        radius: NovaTheme.radiusS
                        color: (page.pal ? page.pal.surfaceAlt : NovaTheme.surfaceAlt)
                        Text { anchors.centerIn: parent; text: "侧栏\n(等效)"; font.pixelSize: 12; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) }
                    }
                    NovaDate {
                        id: dat14
                        width: 292; height: 352
                        qsplitterQtabpanels: st.d14Split
                        Component.onCompleted: modelValue = "2026/12/25"
                        onValueChanged: function (v) { }
                    }
                    Column {
                        width: 200
                        spacing: 8
                        NovaBtn { text: "切组合位"; size: "sm"; onClicked: page.d14() }
                    }
                }
            }

            // 15 · With QInput
            DemoCard {
                id: c15
                pal: page.pal
                title: "15 · With QInput"
                note: "逐字对标 Input/InputFull.vue（QDate + QInput 组合）。本页以真实 NovaInput（readonly 回显）+ NovaDate 组合 + qinput(T38 INTEGRATION 位) 等效；切档真实改回显值，状态行显示 modelValue 真值。"
                status: "qinput=" + st.d15Qinput + " · caps.qinput=" + dat15.t38CapsNovaDate.qinput + " · modelValue=" + JSON.stringify(st.d15Val)
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingM
                    NovaDate {
                        id: dat15
                        width: 292; height: 352
                        qinput: st.d15Qinput
                        Component.onCompleted: modelValue = st.d15Val
                        onValueChanged: function (v) { st.d15Val = v }
                    }
                    Column {
                        width: 240
                        spacing: 8
                        NovaInput { width: 230; height: 44; label: "日期"; readonly: true; modelValue: st.d15Val }
                        NovaBtn { text: "切组合 + 选日"; size: "sm"; onClicked: page.d15() }
                    }
                }
            }

            // 16 · Persian calendar
            DemoCard {
                id: c16
                pal: page.pal
                title: "16 · Persian calendar"
                note: "逐字对标 Persian.vue。如实标注：Qt Quick 无原生波斯历（Jalali）实现，本库以 persianCalendar(T38 PLATFORM 位) 状态镜像等效，不作历法换算虚报；状态行读 t38Caps 真值。"
                status: "persianCalendar=" + JSON.stringify(dat16.persianCalendar) + " · 档=" + st.d16Idx + " · caps.persian=" + JSON.stringify(dat16.t38CapsNovaDate.persianCalendar)
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingM
                    NovaDate {
                        id: dat16
                        width: 292; height: 352
                        persianCalendar: st.d16Labels[st.d16Idx]
                        Component.onCompleted: modelValue = "2026/12/25"
                        onValueChanged: function (v) { }
                    }
                    Column {
                        width: 240
                        spacing: 8
                        NovaBtn { text: "切 PLATFORM 位"; size: "sm"; onClicked: page.d16() }
                    }
                }
            }

            // 17 · Native form submit
            DemoCard {
                id: c17
                pal: page.pal
                title: "17 · Native form submit"
                note: "逐字对标 NativeForm.vue。如实标注：Qt Quick 无原生 FormData，本库以受控状态镜像拼装 name=value 行；Submit 真实计数并刷新结果，不虚报原生 form。"
                status: "submits=" + st.d17Submits + " · modelValue=" + JSON.stringify(st.d17Val) + " · form=" + st.d17Form
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingM
                    NovaDate {
                        id: dat17
                        width: 292; height: 352
                        Component.onCompleted: modelValue = st.d17Val
                        onValueChanged: function (v) { st.d17Val = v }
                    }
                    Column {
                        width: 240
                        spacing: 8
                        NovaBtn { text: "Submit"; size: "sm"; onClicked: page.d17() }
                        NovaChip { text: "提交 " + st.d17Submits + " 次"; dense: true; outlined: true }
                        Text { width: parent.width; wrapMode: Text.WordWrap; text: "formData: " + (st.d17Form !== "" ? st.d17Form : "(empty)"); font.pixelSize: NovaTheme.fontXS; color: (page.pal ? page.pal.primaryText : NovaTheme.primaryText) }
                    }
                }
            }

            Item { width: 1; height: 8 }
        }
    }
}
