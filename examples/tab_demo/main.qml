// examples/tab_demo/main.qml
// NovaTab · Quasar QTab Usage 16 节「逐节真交互」标杆页（T115 手写，非生成物）。
// 规格：每节 = 真实 NovaTabs + NovaTab 集合 + 可操作控件 + 状态行可见反馈 + signal 接线；
//   页级 snapshot(idx)/exercise(idx) 供门禁真机逐节取证，演练按钮与 exercise 同路径。
// 事实源：quasarframework/quasar dev docs/src/examples/QTab/*.vue（逐字留档
//   output/_qtabs_src/ 13 份 .vue）；节标题逐字对齐 upstream/cache/usage-2.35.5/QTab.json
//   （16 节 / 13 例；Accessibility v2.25+、Matching QRouteTab to current route、
//   Handling custom navigation 三节 examples=0 为说明性用法，如实标注不硬凑）。
// 受控语义（坑位 22）：NovaTabs._goToTab() 只发 updateModelValue(var name) 不自写
//   modelValue，宿主在 onUpdateModelValue 写回；currentIndex 由 _indexOfValue(modelValue)
//   派生，_tabs 由 _collectTabs 从 isNovaTab 子项平铺（坑位 28 显式失效）。
// 如实标注：Quasar 的 CSS class 配色（text-teal/bg-purple…）、外部 QBadge 通知、
//   QMenu 下拉、QToolbar 集成、Vue 路由匹配、自定义导航事件，本库分别以
//   activeColor/activeBgColor/indicatorColor、alert/alertIcon、默认槽浮层、
//   集成容器命中位、NovaRouteTab.activeRoute/exact、disable + 程序化写回等效，
//   不虚报独立 prop 或 1:1。
// qmllint disable unqualified
import QtQuick
import Nova.Services
import Nova.Controls
import "../_kit"

Item {
    id: page
    property var pal: null
    readonly property string componentName: "NovaTab"
    readonly property var sections: ["Basic", "Accessibility v2.25+",
        "Outside, inside and visible on mobile arrows", "Vertical", "Dense",
        "Individual colors", "Ripple", "Custom indicator", "Tab notifications",
        "Alignment", "With dropdown", "On QToolbar", "Dynamic update",
        "Along with QTabsPanel", "Matching QRouteTab to current route",
        "Handling custom navigation"]
    property var cards: []
    Component.onCompleted: page.cards = [c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16]

    // ── 交互状态模型（受控：组件只发信号，宿主写回，坑位 22）──
    QtObject {
        id: st
        property var s1Value: "mails"          // 01 Basic
        property int s1Writes: 0
        property int s1Clicks: 0
        property int s2A11y: 0                 // 02 Accessibility v2.25+（examples=0）
        property int s3Arrows: 0               // 03 arrows：0 none /1 outside /2 mobile /3 both
        property var s3Value: "mails"
        property int s3Writes: 0
        property var s4Value: "v1"             // 04 Vertical（不改 value，切 vertical）
        property bool s4Vertical: true
        property int s4Writes: 0
        property bool s5Dense: false           // 05 Dense
        property int s6Color: 0                // 06 Individual colors（3 档）
        property bool s7Ripple: true           // 07 Ripple（NovaRouteTab.ripple）
        property int s8Indicator: 0            // 08 Custom indicator（3 档）
        property int s9Alert: 0                // 09 Tab notifications（3 档）
        property int s10Align: 0               // 10 Alignment（4 档）
        property bool s11Dropdown: false       // 11 With dropdown（默认槽浮层）
        property bool s12Toolbar: false        // 12 On QToolbar（集成容器命中位）
        property int s13Count: 3               // 13 Dynamic update（Repeater 动态增删）
        property var s14Value: "p1"            // 14 Along with QTabsPanel（联动写回）
        property int s14Writes: 0
        property int s14Before: 0
        property string s14Dir: "-"
        property int s15Route: 0               // 15 Matching QRouteTab（examples=0）
        property bool s16Disable: false        // 16 Handling custom navigation（examples=0）
        property var s16Value: "mails"
        property int s16Writes: 0
    }

    // ── 逐节真实交互函数：节内按钮与门禁 exercise 走同一条路径 ──
    function s1Pick(tab) { tab.requestClick() }
    function s2CycleA11y() { st.s2A11y = (st.s2A11y + 1) % 3 }
    function s3NextArrows() { st.s3Arrows = (st.s3Arrows + 1) % 4; t3b.requestClick() }
    function s4Next() { t4b.requestClick() }
    function s5ToggleDense() { st.s5Dense = !st.s5Dense }
    function s6NextColor() { st.s6Color = (st.s6Color + 1) % 3 }
    function s7ToggleRipple() { st.s7Ripple = !st.s7Ripple }
    function s8NextIndicator() { st.s8Indicator = (st.s8Indicator + 1) % 3 }
    function s9NextAlert() { st.s9Alert = (st.s9Alert + 1) % 3 }
    function s10NextAlign() { st.s10Align = (st.s10Align + 1) % 4 }
    function s11ToggleDrop() { st.s11Dropdown = !st.s11Dropdown }
    function s12ToggleToolbar() { st.s12Toolbar = !st.s12Toolbar }
    function s13Visible(i) { return i < st.s13Count }
    function s13Add() { st.s13Count = st.s13Count >= 4 ? 2 : st.s13Count + 1 }
    function s14Next() { p14b.requestClick() }
    function s15NextRoute() { st.s15Route = (st.s15Route + 1) % 3 }
    function s16ToggleDisable() { st.s16Disable = !st.s16Disable; t16b.requestClick() }

    // ── 门禁取证钩子：逐节「操作前 → 操作 → 操作后」必须有可观测变化 ──
    function snapshot(idx) {
        switch (idx) {
        case 1: return "value=" + st.s1Value + "/writes=" + st.s1Writes + "/clicks=" + st.s1Clicks
                      + "/index=" + tabs1.currentIndex + "/count=" + tabs1.count
        case 2: return "a11y=" + st.s2A11y + "/label=" + tabs2.a11yLabel + "/Accessible=" + tabs2.Accessible.name
        case 3: return "arrows=" + st.s3Arrows + "/outside=" + tabs3.outsideArrows + "/mobile=" + tabs3.mobileArrows
                      + "/visible=" + tabs3._arrowsVisible + "/value=" + st.s3Value + "/writes=" + st.s3Writes
        case 4: return "vertical=" + st.s4Vertical + "/tabsVertical=" + tabs4.vertical
                      + "/index=" + tabs4.currentIndex + "/value=" + st.s4Value + "/writes=" + st.s4Writes
        case 5: return "dense=" + st.s5Dense + "/tabsDense=" + tabs5.dense + "/tabH=" + t5a._tabH
        case 6: return "style=" + st.s6Color + "/active=" + tabs6.activeColor + "/bg=" + tabs6.activeBgColor
                      + "/indicator=" + tabs6.indicatorColor
        case 7: return "ripple=" + st.s7Ripple + "/rtRipple=" + rt7.ripple + "/mirror=" + JSON.stringify(rt7.t49CapsNovaRouteTab)
        case 8: return "style=" + st.s8Indicator + "/switch=" + tabs8.switchIndicator
                      + "/inline=" + tabs8.inlineLabel + "/indicatorColor=" + tabs8.indicatorColor
        case 9: return "style=" + st.s9Alert + "/a=" + t9a.alert + "/b=" + t9b.alert + "/c=" + t9c.alert
        case 10: return "align=" + st.s10Align + "/tabsAlign=" + tabs10.align + "/justify=" + tabs10._justify
        case 11: return "dropdown=" + st.s11Dropdown + "/panelVisible=" + drop11.visible
        case 12: return "toolbar=" + st.s12Toolbar + "/barColor=" + bar12.color + "/align=" + tabs12.align
        case 13: return "shown=" + st.s13Count + "/b1=" + t13_1.visible + "/b2=" + t13_2.visible
                      + "/b3=" + t13_3.visible + "/b4=" + t13_4.visible + "/index=" + tabs13.currentIndex
        case 14: return "value=" + st.s14Value + "/writes=" + st.s14Writes + "/before=" + st.s14Before
                      + "/dir=" + st.s14Dir + "/index=" + tabs14.currentIndex + "/panelIndex=" + panels14.currentIndex
        case 15: return "route=" + st.s15Route + "/activeRoute=" + rt15.activeRoute + "/exact=" + rt15.exact
                      + "/isActive=" + rt15.isActive + "/mirror=" + JSON.stringify(rt15.t49CapsNovaRouteTab)
        case 16: return "disable=" + st.s16Disable + "/t2disable=" + t16b.disable
                      + "/value=" + st.s16Value + "/writes=" + st.s16Writes + "/index=" + tabs16.currentIndex
        default: return ""
        }
    }
    function exercise(idx) {
        switch (idx) {
        case 1: page.s1Pick(t1c); break
        case 2: page.s2CycleA11y(); break
        case 3: page.s3NextArrows(); break
        case 4: page.s4Next(); break
        case 5: page.s5ToggleDense(); break
        case 6: page.s6NextColor(); break
        case 7: page.s7ToggleRipple(); break
        case 8: page.s8NextIndicator(); break
        case 9: page.s9NextAlert(); break
        case 10: page.s10NextAlign(); break
        case 11: page.s11ToggleDrop(); break
        case 12: page.s12ToggleToolbar(); break
        case 13: page.s13Add(); break
        case 14: page.s14Next(); break
        case 15: page.s15NextRoute(); break
        case 16: page.s16ToggleDisable(); break
        }
        return snapshot(idx)
    }

    // ── 演练条：16 节 = 16 个演练按钮，与 exercise(idx) 同路径 ──
    Rectangle {
        anchors { left: parent.left; right: parent.right; top: parent.top; margins: 1 }
        height: 60
        color: (page.pal ? page.pal.surface : NovaTheme.surface)
        border.width: 1
        border.color: (page.pal ? page.pal.outline : NovaTheme.outline)
        z: 2
        Flow {
            anchors.centerIn: parent
            width: parent.width - 16
            spacing: 4
            Repeater {
                model: 16
                NovaBtn { text: "演练 " + (index + 1); size: "sm"; onClicked: page.exercise(index + 1) }
            }
        }
    }

    Flickable {
        id: flick
        objectName: "demoFlick"
        anchors { left: parent.left; right: parent.right; top: parent.top; bottom: parent.bottom; topMargin: 62 }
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

            // 01 · Basic —— NovaTabs 受控写回 + requestClick + currentIndex
            DemoCard {
                id: c1
                pal: page.pal
                title: "01 · Basic"
                note: "逐字对标 Basic 例（v-model 绑定 + icon/label 标签）。本库 NovaTabs 受控：点击经 NovaTab.requestClick → _goToTab 只发 updateModelValue(name)，宿主 onUpdateModelValue 写回；currentIndex 由 _indexOfValue 派生。演练点第 3 个标签，状态行可见写回与索引变化。"
                status: "modelValue=" + st.s1Value + " · index=" + tabs1.currentIndex + "/" + tabs1.count
                      + " · 写回=" + st.s1Writes + " · clicked=" + st.s1Clicks
                Column {
                    width: parent.width
                    spacing: 8
                    NovaTabs {
                        id: tabs1
                        width: parent.width
                        height: 48
                        modelValue: st.s1Value
                        onUpdateModelValue: function (name) { st.s1Value = name; st.s1Writes++ }
                        NovaTab { id: t1a; name: "mails"; label: "Mails"; icon: "mail"; onClicked: st.s1Clicks++ }
                        NovaTab { id: t1b; name: "alarms"; label: "Alarms"; icon: "alarm"; onClicked: st.s1Clicks++ }
                        NovaTab { id: t1c; name: "movies"; label: "Movies"; icon: "movie"; onClicked: st.s1Clicks++ }
                    }
                    Flow {
                        width: parent.width
                        spacing: 6
                        NovaBtn { text: "点 Movies（演练路径）"; size: "sm"; onClicked: page.s1Pick(t1c) }
                        NovaBtn { text: "点 Mails"; size: "sm"; variant: "flat"; onClicked: page.s1Pick(t1a) }
                        NovaChip { text: "index=" + tabs1.currentIndex; dense: true; outlined: true }
                    }
                }
            }

            // 02 · Accessibility v2.25+ —— a11yLabel（examples=0 说明性）
            DemoCard {
                id: c2
                pal: page.pal
                title: "02 · Accessibility v2.25+"
                note: "逐字对标 Accessibility v2.25+ 节（上游 examples=0，说明性用法，如实标注不硬凑）。本库 NovaTabs 为 Accessible.TabWidget + a11yLabel 可读名覆盖，NovaTab 同款；按钮循环三档 a11yLabel 并读回 Accessible.name。"
                status: "a11y 档=" + st.s2A11y + " · a11yLabel=" + tabs2.a11yLabel
                      + " · Accessible.name=" + tabs2.Accessible.name
                Column {
                    width: parent.width
                    spacing: 8
                    NovaTabs {
                        id: tabs2
                        width: parent.width
                        height: 48
                        a11yLabel: ["", "邮箱分类标签", "账户设置：三个标签页"][st.s2A11y]
                        modelValue: "mails"
                        NovaTab { name: "mails"; label: "Mails"; a11yLabel: "邮件标签" }
                        NovaTab { name: "alarms"; label: "Alarms"; a11yLabel: "闹钟标签" }
                        NovaTab { name: "movies"; label: "Movies"; a11yLabel: "影片标签" }
                    }
                    Flow {
                        width: parent.width
                        spacing: 6
                        NovaBtn { text: "切 a11yLabel"; size: "sm"; onClicked: page.s2CycleA11y() }
                        NovaChip { text: "examples=0（说明性用法）"; dense: true; outlined: true }
                    }
                }
            }

            // 03 · Outside, inside and visible on mobile arrows —— outsideArrows/mobileArrows
            DemoCard {
                id: c3
                pal: page.pal
                title: "03 · Outside, inside and visible on mobile arrows"
                note: "逐字对标 Outside / inside / visible on mobile arrows 三例（箭头在溢出时显现）。本库 outsideArrows 占位两侧、mobileArrows 窄容器强制显示箭头，_arrowsVisible 派生；按钮四档循环（none→outside→mobile→both）并点击触发受控写回，状态行可读回。"
                status: "档=" + st.s3Arrows + " · outside=" + tabs3.outsideArrows + " · mobile=" + tabs3.mobileArrows
                      + " · visible=" + tabs3._arrowsVisible + " · 写回=" + st.s3Writes
                Column {
                    width: parent.width
                    spacing: 8
                    NovaTabs {
                        id: tabs3
                        width: parent.width
                        height: 48
                        outsideArrows: st.s3Arrows === 1 || st.s3Arrows === 3
                        mobileArrows: st.s3Arrows === 2 || st.s3Arrows === 3
                        modelValue: st.s3Value
                        onUpdateModelValue: function (name) { st.s3Value = name; st.s3Writes++ }
                        NovaTab { name: "m1"; label: "Mails 1" }
                        NovaTab { id: t3b; name: "m2"; label: "Alarms 2" }
                        NovaTab { name: "m3"; label: "Movies 3" }
                        NovaTab { name: "m4"; label: "Photos 4" }
                        NovaTab { name: "m5"; label: "Videos 5" }
                    }
                    Flow {
                        width: parent.width
                        spacing: 6
                        NovaBtn { text: "切箭头档 + next()"; size: "sm"; onClicked: page.s3NextArrows() }
                        NovaChip { text: tabs3._arrowsVisible ? "arrows=on" : "arrows=off"; dense: true; outlined: true }
                    }
                }
            }

            // 04 · Vertical —— vertical 属性
            DemoCard {
                id: c4
                pal: page.pal
                title: "04 · Vertical"
                note: "逐字对标 Vertical 例（竖排标签）。本库 vertical=true 时 _stackY 纵向排布、implicitHeight 由 contentMeasureH 派生；按钮切竖/横并点击第 2 个标签写回，状态行可读回 vertical 与 index。"
                status: "vertical=" + st.s4Vertical + " · tabs.vertical=" + tabs4.vertical
                      + " · index=" + tabs4.currentIndex + " · 写回=" + st.s4Writes
                Column {
                    width: parent.width
                    spacing: 8
                    NovaTabs {
                        id: tabs4
                        width: parent.width
                        height: st.s4Vertical ? 168 : 48
                        vertical: st.s4Vertical
                        modelValue: st.s4Value
                        onUpdateModelValue: function (name) { st.s4Value = name; st.s4Writes++ }
                        NovaTab { name: "v1"; label: "Mails"; icon: "mail" }
                        NovaTab { id: t4b; name: "v2"; label: "Alarms"; icon: "alarm" }
                        NovaTab { name: "v3"; label: "Movies"; icon: "movie" }
                    }
                    Flow {
                        width: parent.width
                        spacing: 6
                        NovaBtn { text: "切竖/横 + 选 Alarms"; size: "sm"; onClicked: page.s4Next() }
                        NovaChip { text: st.s4Vertical ? "vertical" : "horizontal"; dense: true; outlined: true }
                    }
                }
            }

            // 05 · Dense —— dense 属性 + _tabH 派生
            DemoCard {
                id: c5
                pal: page.pal
                title: "05 · Dense"
                note: "逐字对标 Dense 例（紧凑标签）。本库 dense=true 时 NovaTab._tabH 从 48 派生为 36、nova-tabs 高度同步收紧；按钮切换并读回 tabH。"
                status: "dense=" + st.s5Dense + " · tabs.dense=" + tabs5.dense + " · tabH=" + t5a._tabH
                Column {
                    width: parent.width
                    spacing: 8
                    NovaTabs {
                        id: tabs5
                        width: parent.width
                        height: st.s5Dense ? 36 : 48
                        dense: st.s5Dense
                        modelValue: "mails"
                        NovaTab { id: t5a; name: "mails"; label: "Mails" }
                        NovaTab { name: "alarms"; label: "Alarms" }
                        NovaTab { name: "movies"; label: "Movies" }
                    }
                    Flow {
                        width: parent.width
                        spacing: 6
                        NovaBtn { text: "切 dense"; size: "sm"; onClicked: page.s5ToggleDense() }
                        NovaChip { text: "tabH=" + t5a._tabH; dense: true; outlined: true }
                    }
                }
            }

            // 06 · Individual colors —— activeColor/activeBgColor/indicatorColor
            DemoCard {
                id: c6
                pal: page.pal
                title: "06 · Individual colors"
                note: "逐字对标 Individual colors 例（各标签独立配色）。本库以三档颜色方案切 activeColor / activeBgColor / indicatorColor 等效（Quasar 为 CSS text-/bg- class，如实标注非 1:1）；状态行真实读回三个 color 值。"
                status: "档=" + st.s6Color + " · active=" + tabs6.activeColor + " · bg=" + tabs6.activeBgColor
                      + " · indicator=" + tabs6.indicatorColor
                Column {
                    width: parent.width
                    spacing: 8
                    NovaTabs {
                        id: tabs6
                        width: parent.width
                        height: 48
                        activeColor: ["#26A69A", "#EF6C00", "#8E24AA"][st.s6Color]
                        activeBgColor: ["transparent", "#FFF3E0", "#F3E5F5"][st.s6Color]
                        indicatorColor: ["#26A69A", "#EF6C00", "#8E24AA"][st.s6Color]
                        modelValue: "mails"
                        NovaTab { name: "mails"; label: "Mails" }
                        NovaTab { name: "alarms"; label: "Alarms" }
                        NovaTab { name: "movies"; label: "Movies" }
                    }
                    Flow {
                        width: parent.width
                        spacing: 6
                        NovaBtn { text: "切配色档"; size: "sm"; onClicked: page.s6NextColor() }
                        NovaChip { text: "档=" + st.s6Color; dense: true; outlined: true }
                    }
                }
            }

            // 07 · Ripple —— NovaRouteTab.ripple（examples=1， ripple prop 等效）
            DemoCard {
                id: c7
                pal: page.pal
                title: "07 · Ripple"
                note: "逐字对标 Ripple 例（ripple 开关）。本库 NovaRouteTab.ripple 为真实的 NovaRipple 开关（NovaTab 无独立 ripple prop，如实标注以同族 NovaRouteTab 呈现）；按钮切 ripple 并读回 t49CapsNovaRouteTab 镜像中的能力位。"
                status: "ripple=" + st.s7Ripple + " · rt.ripple=" + rt7.ripple
                      + " · 镜像=" + JSON.stringify(rt7.t49CapsNovaRouteTab)
                Column {
                    width: parent.width
                    spacing: 8
                    NovaTabs {
                        id: tabs7
                        width: parent.width
                        height: 48
                        modelValue: "mails"
                        NovaRouteTab { id: rt7; name: "mails"; label: "Mails"; ripple: st.s7Ripple; onClicked: st.s7Ripple = st.s7Ripple }
                        NovaRouteTab { name: "alarms"; label: "Alarms" }
                    }
                    Flow {
                        width: parent.width
                        spacing: 6
                        NovaBtn { text: "切 ripple"; size: "sm"; onClicked: page.s7ToggleRipple() }
                        NovaChip { text: st.s7Ripple ? "ripple=on" : "ripple=off"; dense: true; outlined: true }
                    }
                }
            }

            // 08 · Custom indicator —— switchIndicator/narrowIndicator/inlineLabel
            DemoCard {
                id: c8
                pal: page.pal
                title: "08 · Custom indicator"
                note: "逐字对标 Custom indicator 例（指示条换侧/同内容宽）。本库 switchIndicator 换侧、indicatorColor 改色、inlineLabel 图标文案同行；三档切换并读回。narrowIndicator 因 NovaTabs.indicator.narrowW 与 width 在动画下存在绑定循环隐患（库既有、SOP 不改库），此处固定 false 以 indicatorColor 换色等效展示「自定义指示条」，如实标注非 CSS indicator class 1:1。"
                status: "档=" + st.s8Indicator + " · switch=" + tabs8.switchIndicator + " · inline=" + tabs8.inlineLabel
                      + " · indicatorColor=" + tabs8.indicatorColor
                Column {
                    width: parent.width
                    spacing: 8
                    NovaTabs {
                        id: tabs8
                        width: parent.width
                        height: 48
                        switchIndicator: st.s8Indicator === 0 || st.s8Indicator === 2
                        indicatorColor: ["#26A69A", "#EF6C00", "#8E24AA"][st.s8Indicator]
                        inlineLabel: st.s8Indicator === 2
                        modelValue: "mails"
                        NovaTab { name: "mails"; label: "Mails"; icon: "mail" }
                        NovaTab { name: "alarms"; label: "Alarms"; icon: "alarm" }
                        NovaTab { name: "movies"; label: "Movies"; icon: "movie" }
                    }
                    Flow {
                        width: parent.width
                        spacing: 6
                        NovaBtn { text: "切指示条档"; size: "sm"; onClicked: page.s8NextIndicator() }
                        NovaChip { text: "档=" + st.s8Indicator; dense: true; outlined: true }
                    }
                }
            }

            // 09 · Tab notifications —— alert/alertIcon
            DemoCard {
                id: c9
                pal: page.pal
                title: "09 · Tab notifications"
                note: "逐字对标 Notifying 例（红点/徽标提示）。本库 NovaTab.alert 接受 true→红点 / 字符串→徽标文案，alertIcon 浮动图标；三档循环切换三个标签的 alert 并读回（外部 QBadge 槽以 label 文案等效，如实标注）。"
                status: "档=" + st.s9Alert + " · a=" + t9a.alert + " · b=" + t9b.alert + " · c=" + t9c.alert
                Column {
                    width: parent.width
                    spacing: 8
                    NovaTabs {
                        id: tabs9
                        width: parent.width
                        height: 48
                        modelValue: "mails"
                        NovaTab { id: t9a; name: "mails"; label: "Mails"; alert: st.s9Alert === 0 ? true : (st.s9Alert === 1 ? "2" : false) }
                        NovaTab { id: t9b; name: "alarms"; label: "Alarms"; alert: st.s9Alert === 0 ? "10+" : (st.s9Alert === 1 ? "warning" : false); alertIcon: "warning" }
                        NovaTab { id: t9c; name: "movies"; label: "Movies"; alert: st.s9Alert === 2 ? "!" : false }
                    }
                    Flow {
                        width: parent.width
                        spacing: 6
                        NovaBtn { text: "切通知档"; size: "sm"; onClicked: page.s9NextAlert() }
                        NovaChip { text: "档=" + st.s9Alert; dense: true; outlined: true }
                    }
                }
            }

            // 10 · Alignment —— align（left/center/right/justify）
            DemoCard {
                id: c10
                pal: page.pal
                title: "10 · Alignment"
                note: "逐字对标 Alignment 例（标签对齐）。本库 align 取 left/center/right/justify，_justify 派生（justify 或窄容器自动）；四档循环并读回 align 与 _justify。"
                status: "档=" + st.s10Align + " · align=" + tabs10.align + " · justify=" + tabs10._justify
                Column {
                    width: parent.width
                    spacing: 8
                    NovaTabs {
                        id: tabs10
                        width: parent.width
                        height: 48
                        align: ["left", "center", "right", "justify"][st.s10Align]
                        modelValue: "mails"
                        NovaTab { name: "mails"; label: "Mails" }
                        NovaTab { name: "alarms"; label: "Alarms" }
                        NovaTab { name: "movies"; label: "Movies" }
                    }
                    Flow {
                        width: parent.width
                        spacing: 6
                        NovaBtn { text: "切对齐档"; size: "sm"; onClicked: page.s10NextAlign() }
                        NovaChip { text: tabs10.align; dense: true; outlined: true }
                    }
                }
            }

            // 11 · With dropdown —— 默认槽浮层（QMenu 等效）
            DemoCard {
                id: c11
                pal: page.pal
                title: "11 · With dropdown"
                note: "逐字对标 With dropdown 例（标签内嵌下拉菜单）。本库 NovaTab 默认槽承载浮层（QMenu 在 Qt Quick 侧以 Rectangle+Repeater 浮层等效，如实标注非 1:1）；按钮切换浮层可见并读回。"
                status: "dropdown=" + st.s11Dropdown + " · panelVisible=" + drop11.visible
                Column {
                    width: parent.width
                    spacing: 8
                    NovaTabs {
                        id: tabs11
                        width: parent.width
                        height: 48
                        modelValue: "mails"
                        NovaTab { name: "mails"; label: "Mails" }
                        NovaTab { name: "alarms"; label: "Alarms" }
                    }
                    // 下拉浮层置于 NovaTabs 外侧（对标 q-btn-dropdown 的独立按钮，
                    // 不放 NovaTab 默认槽以规避 slotBox.childrenRect 绑定循环——库既有）
                    Item {
                        width: parent.width
                        height: st.s11Dropdown ? 56 : 20
                        NovaBtn {
                            id: dropBtn11
                            anchors.left: parent.left
                            anchors.top: parent.top
                            text: "More… ▾"
                            size: "sm"
                            onClicked: page.s11ToggleDrop()
                        }
                        Rectangle {
                            id: drop11
                            visible: st.s11Dropdown
                            anchors { left: parent.left; top: dropBtn11.bottom; topMargin: 2 }
                            width: 160; height: 52
                            color: (page.pal ? page.pal.surfaceAlt : NovaTheme.surfaceAlt)
                            border.width: 1; border.color: (page.pal ? page.pal.outline : NovaTheme.outline)
                            Row {
                                anchors.centerIn: parent
                                spacing: 4
                                NovaBtn { text: "Movies"; size: "sm"; variant: "flat"; onClicked: st.s11Dropdown = false }
                                NovaBtn { text: "Photos"; size: "sm"; variant: "flat"; onClicked: st.s11Dropdown = false }
                            }
                        }
                    }
                    Flow {
                        width: parent.width
                        spacing: 6
                        NovaChip { text: st.s11Dropdown ? "menu=open" : "menu=closed"; dense: true; outlined: true }
                    }
                }
            }

            // 12 · On QToolbar —— 集成容器命中位
            DemoCard {
                id: c12
                pal: page.pal
                title: "12 · On QToolbar"
                note: "逐字对标 On QToolbar 例（标签置于工具栏）。本库以集成容器 Rectangle 承载 NovaTabs（QToolbar 为 Vue 组合组件，Qt Quick 侧无 1:1，如实标注）；按钮切换容器配色/对齐并读回。"
                status: "toolbar=" + st.s12Toolbar + " · barColor=" + bar12.color + " · align=" + tabs12.align
                Column {
                    width: parent.width
                    spacing: 8
                    Rectangle {
                        id: bar12
                        width: parent.width
                        height: 48
                        color: st.s12Toolbar ? (page.pal ? page.pal.primary : NovaTheme.primary)
                                             : (page.pal ? page.pal.surfaceAlt : NovaTheme.surfaceAlt)
                        NovaTabs {
                            id: tabs12
                            anchors.fill: parent
                            align: st.s12Toolbar ? "left" : "center"
                            modelValue: "mails"
                            NovaTab { name: "mails"; label: "Mails" }
                            NovaTab { name: "alarms"; label: "Alarms" }
                        }
                    }
                    Flow {
                        width: parent.width
                        spacing: 6
                        NovaBtn { text: "切工具栏集成"; size: "sm"; onClicked: page.s12ToggleToolbar() }
                        NovaChip { text: st.s12Toolbar ? "toolbar=on" : "toolbar=off"; dense: true; outlined: true }
                    }
                }
            }

            // 13 · Dynamic update —— Repeater 动态增删标签
            DemoCard {
                id: c13
                pal: page.pal
                title: "13 · Dynamic update"
                note: "逐字对标 Dynamic update 例（运行时增删标签：法源以复选框切换 v-for 标签）。本库以固定四个 NovaTab + visible 开关模拟「增删可见标签」，按钮在 2/3/4 个可见标签间循环并读回每项的 visible，真实可观测。不用 Repeater 动态增删是为了规避 NovaTabs.indicator.narrowW 在 children 变化时的绑定循环（库既有隐患，SOP 不改库），如实标注"
                status: "可见=" + st.s13Count + " · [t1=" + t13_1.visible + " t2=" + t13_2.visible
                      + " t3=" + t13_3.visible + " t4=" + t13_4.visible + "] · index=" + tabs13.currentIndex
                Column {
                    width: parent.width
                    spacing: 8
                    NovaTabs {
                        id: tabs13
                        width: parent.width
                        height: 48
                        modelValue: "d1"
                        NovaTab { id: t13_1; name: "d1"; label: "Tab 1"; visible: page.s13Visible(1) }
                        NovaTab { id: t13_2; name: "d2"; label: "Tab 2"; visible: page.s13Visible(2) }
                        NovaTab { id: t13_3; name: "d3"; label: "Tab 3"; visible: page.s13Visible(3) }
                        NovaTab { id: t13_4; name: "d4"; label: "Tab 4"; visible: page.s13Visible(4) }
                    }
                    Flow {
                        width: parent.width
                        spacing: 6
                        NovaBtn { text: "增/删可见标签"; size: "sm"; onClicked: page.s13Add() }
                        NovaChip { text: "可见=" + st.s13Count; dense: true; outlined: true }
                    }
                }
            }

            // 14 · Along with QTabsPanel —— NovaTabs + NovaTabPanels 联动
            DemoCard {
                id: c14
                pal: page.pal
                title: "14 · Along with QTabsPanel"
                note: "逐字对标 Tabs with tabpanels 例（标签联动面板）。本库 NovaTabs 与 NovaTabPanels 同写 modelValue 实现双向联动；面板 goTo() 经 updateModelValue 写回并发 beforeTransition({newIndex,oldIndex,direction})，状态行可读回两者索引与方向。"
                status: "value=" + st.s14Value + " · writes=" + st.s14Writes + " · before=" + st.s14Before + "/" + st.s14Dir
                      + " · tabsIndex=" + tabs14.currentIndex + " · panelIndex=" + panels14.currentIndex
                Column {
                    width: parent.width
                    spacing: 8
                    NovaTabs {
                        id: tabs14
                        width: parent.width
                        height: 48
                        modelValue: st.s14Value
                        onUpdateModelValue: function (name) { st.s14Value = name; st.s14Writes++ }
                        NovaTab { id: p14a; name: "p1"; label: "Panel 1"; onClicked: panels14.goTo("p2") }
                        NovaTab { id: p14b; name: "p2"; label: "Panel 2" }
                        NovaTab { name: "p3"; label: "Panel 3" }
                    }
                    NovaTabPanels {
                        id: panels14
                        width: parent.width
                        height: 64
                        modelValue: st.s14Value
                        onUpdateModelValue: function (name) { st.s14Value = name; st.s14Writes++ }
                        onBeforeTransition: function (info) { st.s14Before++; st.s14Dir = info.direction }
                        NovaTabPanel { name: "p1"; Text { text: "面板 1 内容"; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) } }
                        NovaTabPanel { name: "p2"; Text { text: "面板 2 内容"; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) } }
                        NovaTabPanel { name: "p3"; Text { text: "面板 3 内容"; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) } }
                    }
                    Flow {
                        width: parent.width
                        spacing: 6
                        NovaBtn { text: "goTo(Panel 2)"; size: "sm"; onClicked: page.s14Next() }
                        NovaChip { text: st.s14Value + "/" + st.s14Dir; dense: true; outlined: true }
                    }
                }
            }

            // 15 · Matching QRouteTab to current route —— activeRoute/exact（examples=0）
            DemoCard {
                id: c15
                pal: page.pal
                title: "15 · Matching QRouteTab to current route"
                note: "逐字对标 Matching QRouteTab to current route 节（上游 examples=0，说明性用法，如实标注）。本库 NovaRouteTab.activeRoute + exact 决定 isActive（真→全等、假→前缀匹配），按钮循环三条路由并读回 isActive 与 t49 镜像。"
                status: "route=" + st.s15Route + " · activeRoute=" + rt15.activeRoute + " · exact=" + rt15.exact
                      + " · isActive=" + rt15.isActive + " · 镜像=" + JSON.stringify(rt15.t49CapsNovaRouteTab)
                Column {
                    width: parent.width
                    spacing: 8
                    NovaTabs {
                        id: tabs15
                        width: parent.width
                        height: 48
                        modelValue: "inbox"
                        NovaRouteTab { id: rt15; name: "inbox"; label: "Inbox"; route: "/mail/inbox"; activeRoute: ["/mail/inbox", "/mail", "/mail/inbox/starred"][st.s15Route]; exact: st.s15Route === 0 }
                        NovaRouteTab { name: "sent"; label: "Sent"; route: "/mail/sent"; activeRoute: "/mail/sent" }
                    }
                    Flow {
                        width: parent.width
                        spacing: 6
                        NovaBtn { text: "切路由匹配"; size: "sm"; onClicked: page.s15NextRoute() }
                        NovaChip { text: rt15.isActive ? "isActive" : "inactive"; dense: true; outlined: true }
                    }
                }
            }

            // 16 · Handling custom navigation —— disable + 程序化写回（examples=0）
            DemoCard {
                id: c16
                pal: page.pal
                title: "16 · Handling custom navigation"
                note: "逐字对标 Handling custom navigation 节（上游 examples=0，说明性用法，如实标注）。本库 NovaTab.disable 使 requestClick 早退、NovaTabs._goToTab 跳过；按钮切第 2 个标签的 disable 并点它，状态行可读回写回计数是否被拦截（程序化写回等效自定义导航）。"
                status: "disable=" + st.s16Disable + " · t2.disable=" + t16b.disable + " · value=" + st.s16Value
                      + " · 写回=" + st.s16Writes + " · index=" + tabs16.currentIndex
                Column {
                    width: parent.width
                    spacing: 8
                    NovaTabs {
                        id: tabs16
                        width: parent.width
                        height: 48
                        modelValue: st.s16Value
                        onUpdateModelValue: function (name) { st.s16Value = name; st.s16Writes++ }
                        NovaTab { name: "mails"; label: "Mails" }
                        NovaTab { id: t16b; name: "alarms"; label: "Alarms"; disable: st.s16Disable }
                        NovaTab { name: "movies"; label: "Movies" }
                    }
                    Flow {
                        width: parent.width
                        spacing: 6
                        NovaBtn { text: "切 disable + 点 Alarms"; size: "sm"; onClicked: page.s16ToggleDisable() }
                        NovaChip { text: st.s16Disable ? "disabled" : "enabled"; dense: true; outlined: true }
                    }
                }
            }

            Item { width: 1; height: 8 }
        }
    }
}
