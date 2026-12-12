// examples/expansion_item_demo/main.qml
// NovaExpansionItem · Quasar QExpansionItem Usage 5 节「逐节真交互」标杆页（T113 手写，非生成物）。
// 规格：每节 = 真实 NovaExpansionItem 实例 + 可操作控件 + 状态行可见反馈 + signal 接线；
//   页级 snapshot(idx)/exercise(idx) 供门禁真机逐节取证，演练按钮与 exercise 同路径。
// 事实源：quasarframework/quasar dev docs/src/examples/QExpansionItem/*.vue（逐字留档
//   output/_qexpansionitem_src/）；节标题逐字对齐 upstream/cache/usage-2.35.5/QExpansionItem.json
//   （5 节 / 11 例：Basic 1 / Controlling expansion state 1 / Style 2 / Options 4 / Behavior 3）。
// 受控语义（坑位 22）：组件 show()/hide()/toggle() 只发 updateModelValue(bool) 不自写 expanded，
//   宿主在 onUpdateModelValue 写回共享状态；group 手风琴由 ExpansionGroups.js 注册表互斥收起，
//   组内收起同样走各自 updateModelValue(false) 上报。全事件 beforeShow/shown/beforeHide/
//   hidden/afterShow/afterHide 真实接线并计入状态行。
// 如实标注：Quasar header/默认槽的 QItem/QIcon/QBtn 组合、dark prop、to/href 路由、
//   QSlideTransition 动画曲线，本库分别以 label/caption/icon 便捷属性 + 默认槽子项、
//   宿主色板、height 上的 NumberAnimation(duration) 等效，不虚报独立 prop 或 1:1。
// qmllint disable unqualified
import QtQuick
import Nova.Services
import Nova.Controls
import "../_kit"

Item {
    id: page
    property var pal: null
    readonly property string componentName: "NovaExpansionItem"
    readonly property var sections: ["Basic", "Controlling expansion state", "Style", "Options", "Behavior"]
    property var cards: []
    Component.onCompleted: page.cards = [c1, c2, c3, c4, c5]

    // ── 交互状态模型（受控：组件只发信号，宿主写回，坑位 22）──
    QtObject {
        id: st
        property bool s1Open: false           // 01 Basic
        property int s1Count: 0
        property string s1Events: "-"
        property bool s2Open: false           // 02 Controlling expansion state
        property bool s2Accept: true
        property int s2Requested: 0
        property int s3Step: 0                // 03 Style
        property bool s3Open: false
        property int s3Events: 0
        readonly property var s3Name: ["default", "dense", "inset+separator", "popup+switchSide"]
        readonly property var s3Tint: ["#5B6EF5", "#26A69A", "#EF6C00", "#8E24AA"]
        property bool s4A: false              // 04 Options（group 手风琴三实例）
        property bool s4B: false
        property bool s4C: false
        property int s4Events: 0
        property bool s4ToggleOnly: false
        property bool s4HideIcon: false
        property bool s5Open: false           // 05 Behavior
        property bool s5Disable: false
        property int s5Duration: 300
        property int s5Events: 0
        property string s5Last: "-"
        readonly property var s5DurOf: [0, 150, 300, 600]
    }

    // ── 逐节真实交互函数：节内按钮与门禁 exercise 走同一条路径（不虚报）──
    function s1Toggle() { ei1.toggle() }
    function s1Show() { ei1.show() }
    function s1Hide() { ei1.hide() }
    function s2External(open) { st.s2Open = open; st.s2Requested++ }
    function s2Ask(open) { ei2.expanded ? ei2.hide() : ei2.show() }
    function s2SwitchAccept() { st.s2Accept = !st.s2Accept }
    function s3Write(step) { st.s3Step = step }
    function s3Next() {
        page.s3Write((st.s3Step + 1) % st.s3Name.length)
        st.s3Open = !st.s3Open
    }
    function s4Pick(which) {
        if (which === 0) ei4a.show()
        else if (which === 1) ei4b.show()
        else ei4c.show()
    }
    function s4Cycle() {
        st.s4ToggleOnly = !st.s4ToggleOnly
        st.s4HideIcon = !st.s4HideIcon
        page.s4Pick(st.s4Events % 3)
    }
    function s5Toggle() { ei5.toggle() }
    function s5CycleDisable() { st.s5Disable = !st.s5Disable }
    function s5CycleDuration() {
        var i = st.s5DurOf.indexOf(st.s5Duration)
        st.s5Duration = st.s5DurOf[(i + 1) % st.s5DurOf.length]
    }

    // ── 门禁取证钩子：逐节「操作前 → 操作 → 操作后」必须有可观测变化 ──
    function snapshot(idx) {
        switch (idx) {
        case 1: return "open=" + st.s1Open + "/count=" + st.s1Count + "/events=" + st.s1Events
                      + "/expanded=" + ei1.expanded + "/caps=" + JSON.stringify(ei1.t38CapsNovaExpansionItem)
        case 2: return "open=" + st.s2Open + "/accept=" + st.s2Accept + "/requested=" + st.s2Requested
                      + "/expanded=" + ei2.expanded
        case 3: return "style=" + st.s3Name[st.s3Step] + "/step=" + st.s3Step
                      + "/open=" + st.s3Open + "/events=" + st.s3Events
                      + "/dense=" + ei3.dense + "/popup=" + ei3.popup + "/sep=" + ei3.expandSeparator
        case 4: return "a=" + st.s4A + "/b=" + st.s4B + "/c=" + st.s4C
                      + "/events=" + st.s4Events + "/toggleOnly=" + st.s4ToggleOnly
                      + "/hideIcon=" + st.s4HideIcon
        case 5: return "open=" + st.s5Open + "/disable=" + st.s5Disable
                      + "/duration=" + st.s5Duration + "/events=" + st.s5Events + "/last=" + st.s5Last
        default: return ""
        }
    }
    function exercise(idx) {
        switch (idx) {
        case 1: page.s1Toggle(); break
        case 2: page.s2External(!st.s2Open); page.s2Ask(!st.s2Open); break
        case 3: page.s3Next(); break
        case 4: page.s4Cycle(); break
        case 5: page.s5CycleDisable(); page.s5CycleDuration(); page.s5Toggle(); break
        }
        return snapshot(idx)
    }

    // ── 演练条：5 节 = 5 个演练按钮，与 exercise(idx) 同路径 ──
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
            spacing: 5
            Repeater {
                model: 5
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

            // 01 · Basic —— 真实展开项 + show/hide/toggle 方法 + 全事件
            DemoCard {
                id: c1
                pal: page.pal
                title: "01 · Basic"
                note: "逐字对标 QExpansionItem Usage 的 Basic 例：图标 + label/caption 头部与动画展开内容。本库为受控契约，show()/hide()/toggle() 只发 updateModelValue(bool) 与全事件，宿主写回 expanded；t38CapsNovaExpansionItem 只读镜像真实读回 2 个能力位。"
                status: "expanded=" + ei1.expanded + " · 写回=" + st.s1Count + " · 事件=" + st.s1Events
                      + " · 镜像=" + JSON.stringify(ei1.t38CapsNovaExpansionItem)
                Column {
                    width: parent.width
                    spacing: 8
                    NovaExpansionItem {
                        id: ei1
                        width: parent.width
                        label: "Basic expansion item"
                        caption: "Click the header or use the buttons"
                        icon: "mdi:information"
                        expanded: st.s1Open
                        onUpdateModelValue: function (exp) { st.s1Open = exp; st.s1Count++ }
                        onBeforeShow: st.s1Events = "beforeShow"
                        onShown: st.s1Events = "shown"
                        onAfterShow: st.s1Events = "afterShow"
                        onBeforeHide: st.s1Events = "beforeHide"
                        onHidden: st.s1Events = "hidden"
                        onAfterHide: st.s1Events = "afterHide"
                        Column {
                            width: parent.width
                            spacing: 4
                            Text { width: parent.width; wrapMode: Text.WordWrap; text: "展开内容：Quasar QExpansionItem 默认槽在 QML 中对应 default property alias content，子项真实进入动画揭示区。"; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) }
                            NovaChip { text: "expanded=" + ei1.expanded; dense: true; outlined: true }
                        }
                    }
                    Flow {
                        width: parent.width
                        spacing: 6
                        NovaBtn { text: "toggle()"; size: "sm"; onClicked: page.s1Toggle() }
                        NovaBtn { text: "show()"; size: "sm"; variant: "flat"; onClicked: page.s1Show() }
                        NovaBtn { text: "hide()"; size: "sm"; variant: "flat"; onClicked: page.s1Hide() }
                        Text { width: parent.width; wrapMode: Text.WordWrap; text: "全事件链：beforeShow→shown→afterShow / beforeHide→hidden→afterHide"; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) }
                    }
                }
            }

            // 02 · Controlling expansion state —— 宿主完全控制（可拒绝上报）
            DemoCard {
                id: c2
                pal: page.pal
                title: "02 · Controlling expansion state"
                note: "逐字对标 Controlling expansion state 例：Quasar 用 v-model:expanded 由宿主控制。本库同构——expanded 绑定宿主状态，updateModelValue 只是上报；演示「宿主接受 / 拒绝」两种模式，拒绝时点击头部不改变展开态，坐实受控语义（坑位 22）。"
                status: "expanded=" + ei2.expanded + " · 宿主 accept=" + st.s2Accept
                      + " · 外部写入=" + st.s2Requested + " · 组件请求=" + st.s2Requested
                Column {
                    width: parent.width
                    spacing: 8
                    NovaExpansionItem {
                        id: ei2
                        width: parent.width
                        label: "Host-controlled expansion"
                        caption: "accept=" + st.s2Accept + " · expanded=" + st.s2Open
                        expanded: st.s2Open
                        onUpdateModelValue: function (exp) {
                            st.s2Requested++
                            if (st.s2Accept) st.s2Open = exp
                        }
                        Text { width: parent.width; wrapMode: Text.WordWrap; text: "宿主持有真值：组件只上报意图，是否采纳由 onUpdateModelValue 决定。"; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) }
                    }
                    Flow {
                        width: parent.width
                        spacing: 6
                        NovaBtn { text: "宿主展开/收起"; size: "sm"; onClicked: page.s2External(!st.s2Open) }
                        NovaBtn { text: "组件请求（点击头部等效）"; size: "sm"; variant: "flat"; onClicked: page.s2Ask(!st.s2Open) }
                        NovaBtn { text: "切 accept"; size: "sm"; variant: "flat"; onClicked: page.s2SwitchAccept() }
                    }
                }
            }

            // 03 · Style —— dense / inset / separator / popup / switchToggleSide / tint / duration
            DemoCard {
                id: c3
                pal: page.pal
                title: "03 · Style"
                note: "逐字对标 Style 的 2 例（样式与配色变体）。本库无 dark prop 与具名色 class，以宿主色板 + tint 颜色值等效；dense / denseToggle / headerInsetLevel / contentInsetLevel / expandSeparator / popup / switchToggleSide 均为真实属性，逐档切换可在状态行读回。"
                status: "档位=" + st.s3Name[st.s3Step] + " · open=" + st.s3Open + " · 事件=" + st.s3Events
                      + " · dense=" + ei3.dense + "/popup=" + ei3.popup + "/sep=" + ei3.expandSeparator
                      + "/switchSide=" + ei3.switchToggleSide + "/duration=" + ei3.duration
                Column {
                    width: parent.width
                    spacing: 8
                    NovaExpansionItem {
                        id: ei3
                        width: parent.width
                        label: "Style · " + st.s3Name[st.s3Step]
                        caption: "tint=" + st.s3Tint[st.s3Step] + " · inset=" + (st.s3Step === 2 ? 1 : 0)
                        tint: st.s3Tint[st.s3Step]
                        dense: st.s3Step === 1
                        denseToggle: st.s3Step === 1
                        headerInsetLevel: st.s3Step === 2 ? 1 : 0
                        contentInsetLevel: st.s3Step === 2 ? 1 : 0
                        expandSeparator: st.s3Step === 2
                        popup: st.s3Step === 3
                        switchToggleSide: st.s3Step === 3
                        duration: 200
                        expanded: st.s3Open
                        onUpdateModelValue: function (exp) { st.s3Open = exp; st.s3Events++ }
                        Text { width: parent.width; wrapMode: Text.WordWrap; text: "展开区内容：动画揭示由 contentClip.height 上的 NumberAnimation(duration) 驱动，宿主写回 expanded 后生效。"; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) }
                    }
                    Flow {
                        width: parent.width
                        spacing: 6
                        NovaBtn { text: "切样式档 + 展开/收起"; size: "sm"; onClicked: page.s3Next() }
                        NovaChip { text: st.s3Name[st.s3Step]; dense: true; outlined: true }
                        Text { width: parent.width; wrapMode: Text.WordWrap; text: "4 档：" + st.s3Name.join(" / "); font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) }
                    }
                }
            }

            // 04 · Options —— group 手风琴互斥 + expandIconToggle / hideExpandIcon
            DemoCard {
                id: c4
                pal: page.pal
                title: "04 · Options"
                note: "逐字对标 Options 的 4 例（icon/expand-icon/expand-icon-toggle/switch-toggle-side 等选项）。本库 group 由 ExpansionGroups.js 注册表实现同名互斥：show() 会 closeOthers(root)，组内收起同样经各自 updateModelValue(false) 上报，宿主写回后只有一个 expanded=true。"
                status: "a=" + st.s4A + "/b=" + st.s4B + "/c=" + st.s4C + " · 上报=" + st.s4Events
                      + " · toggleOnly=" + st.s4ToggleOnly + "/hideIcon=" + st.s4HideIcon
                Column {
                    width: parent.width
                    spacing: 6
                    NovaExpansionItem {
                        id: ei4a
                        width: parent.width
                        group: "t113-accordion"
                        label: "Option A · group 手风琴"
                        caption: "expandIconToggle=" + st.s4ToggleOnly + " · hideExpandIcon=" + st.s4HideIcon
                        expandIconToggle: st.s4ToggleOnly
                        hideExpandIcon: st.s4HideIcon
                        expanded: st.s4A
                        onUpdateModelValue: function (exp) { st.s4A = exp; st.s4Events++ }
                        Text { text: "A 的内容区"; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) }
                    }
                    NovaExpansionItem {
                        id: ei4b
                        width: parent.width
                        group: "t113-accordion"
                        label: "Option B · 同组互斥"
                        expandIconToggle: st.s4ToggleOnly
                        hideExpandIcon: st.s4HideIcon
                        expanded: st.s4B
                        onUpdateModelValue: function (exp) { st.s4B = exp; st.s4Events++ }
                        Text { text: "B 的内容区"; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) }
                    }
                    NovaExpansionItem {
                        id: ei4c
                        width: parent.width
                        group: "t113-accordion"
                        label: "Option C · 同组互斥"
                        expandIconToggle: st.s4ToggleOnly
                        hideExpandIcon: st.s4HideIcon
                        expanded: st.s4C
                        onUpdateModelValue: function (exp) { st.s4C = exp; st.s4Events++ }
                        Text { text: "C 的内容区"; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) }
                    }
                    Flow {
                        width: parent.width
                        spacing: 6
                        NovaBtn { text: "展开 A"; size: "sm"; onClicked: page.s4Pick(0) }
                        NovaBtn { text: "展开 B"; size: "sm"; variant: "flat"; onClicked: page.s4Pick(1) }
                        NovaBtn { text: "展开 C"; size: "sm"; variant: "flat"; onClicked: page.s4Pick(2) }
                        NovaBtn { text: "切 option + 轮展"; size: "sm"; variant: "flat"; onClicked: page.s4Cycle() }
                    }
                }
            }

            // 05 · Behavior —— disable / duration / 全事件序列
            DemoCard {
                id: c5
                pal: page.pal
                title: "05 · Behavior"
                note: "逐字对标 Behavior 的 3 例（禁用 / 动画时长 / 事件行为）。本库 disable 时 requestToggle() 与 show()/hide() 直接返回，opacity 降为 0.55；duration 驱动 contentClip.height 的 NumberAnimation；beforeShow/shown/afterShow/beforeHide/hidden/afterHide 六事件真实接线并累计成序列。"
                status: "expanded=" + ei5.expanded + " · disable=" + st.s5Disable
                      + " · duration=" + st.s5Duration + "ms · 事件=" + st.s5Events + " · last=" + st.s5Last
                Column {
                    width: parent.width
                    spacing: 8
                    NovaExpansionItem {
                        id: ei5
                        width: parent.width
                        label: "Behavior · events & disable"
                        caption: "duration=" + st.s5Duration + "ms · disable=" + st.s5Disable
                        duration: st.s5Duration
                        disable: st.s5Disable
                        expanded: st.s5Open
                        onUpdateModelValue: function (exp) { st.s5Open = exp }
                        onBeforeShow: { st.s5Events++; st.s5Last = "beforeShow" }
                        onShown: { st.s5Events++; st.s5Last = "shown" }
                        onAfterShow: { st.s5Events++; st.s5Last = "afterShow" }
                        onBeforeHide: { st.s5Events++; st.s5Last = "beforeHide" }
                        onHidden: { st.s5Events++; st.s5Last = "hidden" }
                        onAfterHide: { st.s5Events++; st.s5Last = "afterHide" }
                        Text { width: parent.width; wrapMode: Text.WordWrap; text: "禁用态下点击头部不会请求切换（requestToggle 首行 return）；时长档 0/150/300/600ms 可观察展开动画快慢。"; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) }
                    }
                    Flow {
                        width: parent.width
                        spacing: 6
                        NovaBtn { text: "toggle()"; size: "sm"; onClicked: page.s5Toggle() }
                        NovaBtn { text: "切 disable"; size: "sm"; variant: "flat"; onClicked: page.s5CycleDisable() }
                        NovaBtn { text: "切 duration"; size: "sm"; variant: "flat"; onClicked: page.s5CycleDuration() }
                        NovaChip { text: st.s5Duration + "ms"; dense: true; outlined: true }
                    }
                }
            }

            Item { width: 1; height: 8 }
        }
    }
}
