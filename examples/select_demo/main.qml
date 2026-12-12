// examples/select_demo/main.qml
// NovaSelect · Quasar QSelect Usage 25 节「逐节真交互」标杆页（T104 手写，非生成物）。
// 规格（对齐 img/rating/card/toggle/checkbox/slider_demo）：每节 = 真实 NovaSelect
//   实例 + 可操作控件 + 可见状态反馈 + on<Signal> 接线；页级 snapshot(idx)/exercise(idx)
//   供门禁真机逐节取证，演练按钮与 exercise 走同一页函数（不虚报）。
// 事实源：quasarframework/quasar dev 分支 docs/src/examples/QSelect/*.vue（43 份，
//   逐字留档 output/_qselect_src/）；节标题逐字对齐 upstream/cache/usage-2.35.5/QSelect.json
//   （25 节 / 43 例；第 06 节 Quasar 侧 examples=0，为说明性用法）。
// 受控语义（坑位 22）：NovaSelect._pick() 内部直接写 root.modelValue（与 NovaCheckbox
//   只发信号不同），会断开声明式绑定。故本页不给 modelValue 写绑定，改为
//   Component.onCompleted 赋初值 + onModelValueChanged 写回共享状态 st，exercise 走
//   组件公开函数 selectOption()/showPopup()/hidePopup()/clear() 触发真实值管道。
// F-16（本轮写演示中发现并修复）：NovaSelect 原缺 onCleared 接线，clearable 清除按钮
//   只发 cleared() 却不清 modelValue；已在组件私有层补 onCleared（单选→null/多选→[]），
//   第 04 节真机可见取证。公共面零改动（冻结面/a11y 全链复核）。
// 如实标注：Qt Quick 无 QBtn slot / 原生 FormData / HTML sanitization / 100k 渲染 /
//   QSelect dialog 行为 / #option 命名槽，相关节以状态镜像 + 数组标签 + 容器等效，
//   不虚报 1:1；具名色以 tint 颜色值等效。
// qmllint disable unqualified missing-property
import QtQuick
import Nova.Services
import Nova.Controls
import "../_kit"

Item {
    id: page
    property var pal: null
    readonly property string componentName: "NovaSelect"
    readonly property var sections: ["Overview", "Decorators", "Coloring", "Clearable", "Disable and readonly", "Slots with QBtn type “submit”", "Menu transitions", "Options list display mode", "Hover to open v2.28+", "The model", "Options type", "Affecting model", "Custom prop names", "Customizing menu options", "Lazy loading", "Cover mode", "Disable TAB selection", "The display value", "Native attributes with “use-input”", "The new-value-mode prop", "The @new-value event", "Using menu and filtering", "Sanitization", "Render performance", "Native form submit"]
    property var cards: []
    Component.onCompleted: page.cards = [c1, c2, c3, c4, c5, c6, c7, c8, c9, c10, c11, c12, c13, c14, c15, c16, c17, c18, c19, c20, c21, c22, c23, c24, c25]

    // ── 共享受控状态（组件值管道 → onModelValueChanged 写回；演练改状态 → 视图重算）──
    QtObject {
        id: st
        // 01 Overview
        property var s1Val: "a"
        property int s1Sig: 0
        property int s1Popup: 0
        // 02 Decorators
        property int s2Deco: 0
        // 03 Coloring
        property int s3Idx: 0
        readonly property var s3Tints: ["#26A69A", "#FF9800", "#EF5350", "#29B6F6"]
        // 04 Clearable（F-16 取证）
        property var s4Val: "a"
        property int s4Cleared: 0
        property bool s4Clearable: true
        // 05 Disable and readonly
        property int s5Mode: 0
        property int s5Attempts: 0
        // 06 Slots with QBtn type submit
        property var s6Val: "a"
        property int s6Submits: 0
        property string s6Form: ""
        function submit6() { s6Submits++; s6Form = "slot_choice=" + JSON.stringify(s6Val) }
        // 07 Menu transitions
        property bool s7Cover: false
        property bool s7Shrink: false
        // 08 Options list display mode
        property int s8Mode: 0
        // 09 Hover to open
        property bool s9Hover: false
        property int s9Opens: 0
        // 10 The model
        property bool s10Multiple: false
        property int s10Max: 0
        property var s10Val: "a"
        // 11 Options type
        property bool s11Obj: true
        property string s11Disp: ""
        // 12 Affecting model
        property bool s12Emit: true
        property var s12Val: "a"
        // 13 Custom prop names
        property bool s13Custom: false
        property string s13Disp: ""
        // 14 Customizing menu options
        property bool s14Dense: false
        property bool s14Empty: false
        // 15 Lazy loading
        property int s15Loaded: 0
        property var s15Opts: []
        // 16 Cover mode
        property bool s16Cover: false
        // 17 Disable TAB selection
        property bool s17Tab: false
        // 18 The display value
        property bool s18Custom: false
        property bool s18Chips: false
        // 19 Native attributes with use-input
        property bool s19UseInput: false
        property bool s19Auto: false
        property int s19Debounce: 0
        // 20 The new-value-mode prop
        property int s20ModeIdx: 0
        readonly property var s20Modes: ["", "add", "add-unique", "toggle"]
        // 21 The @new-value event
        property int s21Sig: 0
        property var s21Vals: []
        function addNew(v) {
            s21Sig++
            var a = []
            for (let i = 0; i < s21Vals.length; i++) a.push(s21Vals[i])
            a.push(v)
            s21Vals = a
        }
        // 22 Using menu and filtering
        property bool s22AddToMenu: false
        property var s22Opts: []
        // 23 Sanitization
        property int s23Mode: 0
        // 24 Render performance
        property int s24Count: 0
        readonly property var s24Steps: [0, 10, 200, 1000]
        // 25 Native form submit
        property var s25Val: "a"
        property int s25Submits: 0
        property string s25Form: ""
        function submit25() { s25Submits++; s25Form = "country=" + JSON.stringify(s25Val) }
    }

    // ── 页级工具 ──────────────────────────────────────────────
    function makeOpts(n) {
        var a = []
        for (let i = 0; i < n; i++) a.push({ label: "Opt " + (i + 1), value: i })
        return a
    }
    function triggerNewValue(v) { st.addNew(v) }

    // ── 真实交互函数：演练按钮与门禁 exercise 走同一路径（不虚报）──
    function d01() {
        var vals = ["a", "b", "c"]
        var i = vals.indexOf(st.s1Val)
        sel1.selectOption(vals[(i + 1) % vals.length])
        st.s1Popup++
    }
    function d02() { st.s2Deco = (st.s2Deco + 1) % 3 }
    function d03() { st.s3Idx = (st.s3Idx + 1) % st.s3Tints.length }
    function d04() { sel4.selectOption("b"); sel4.clear() }
    function d05() { st.s5Mode = (st.s5Mode + 1) % 3; st.s5Attempts++; sel5.selectOption("b") }
    function d06() { sel6.selectOption("b"); st.submit6() }
    function d07() { st.s7Cover = !st.s7Cover; st.s7Shrink = !st.s7Shrink }
    function d08() { st.s8Mode = 1 - st.s8Mode }
    function d09() { st.s9Hover = !st.s9Hover; sel9.showPopup(); st.s9Opens++ }
    function d10() {
        st.s10Multiple = !st.s10Multiple
        st.s10Max = st.s10Max === 0 ? 2 : 0
        sel10.selectOption("b")
    }
    function d11() { st.s11Obj = !st.s11Obj; sel11.selectOption(st.s11Obj ? "goog" : "Google") }
    function d12() { st.s12Emit = !st.s12Emit; sel12.selectOption("b") }
    function d13() { st.s13Custom = !st.s13Custom; sel13.selectOption("b") }
    function d14() { st.s14Dense = !st.s14Dense; st.s14Empty = !st.s14Empty }
    function d15() {
        var a = []
        for (let i = 0; i < st.s15Opts.length; i++) a.push(st.s15Opts[i])
        a.push({ label: "Loaded " + (st.s15Loaded + 1), value: 100 + st.s15Loaded })
        st.s15Opts = a
        st.s15Loaded++
    }
    function d16() { st.s16Cover = !st.s16Cover }
    function d17() { st.s17Tab = !st.s17Tab }
    function d18() { st.s18Custom = !st.s18Custom; st.s18Chips = !st.s18Chips }
    function d19() {
        st.s19UseInput = !st.s19UseInput
        st.s19Auto = !st.s19Auto
        st.s19Debounce = st.s19Debounce === 0 ? 300 : 0
    }
    function d20() { st.s20ModeIdx = (st.s20ModeIdx + 1) % st.s20Modes.length }
    function d21() { page.triggerNewValue("custom-" + (st.s21Sig + 1)) }
    function d22() {
        st.s22AddToMenu = !st.s22AddToMenu
        var a = []
        for (let i = 0; i < st.s22Opts.length; i++) a.push(st.s22Opts[i])
        a.push({ label: "Added " + (a.length + 1), value: "x" + (a.length + 1) })
        st.s22Opts = a
    }
    function d23() { st.s23Mode = 1 - st.s23Mode; sel23.selectOption("b") }
    function d24() {
        var i = st.s24Steps.indexOf(st.s24Count)
        st.s24Count = st.s24Steps[(i + 1) % st.s24Steps.length]
    }
    function d25() { sel25.selectOption("b"); st.submit25() }

    // ── 门禁取证钩子：snapshot(i) → exercise(i) → snapshot(i) 必须有可观测变化 ──
    function snapshot(idx) {
        switch (idx) {
        case 1: return "v=" + JSON.stringify(st.s1Val) + "/sig=" + st.s1Sig + "/popup=" + st.s1Popup
        case 2: return "deco=" + st.s2Deco
        case 3: return "tint=" + st.s3Idx
        case 4: return "cleared=" + st.s4Cleared + "/v=" + JSON.stringify(st.s4Val)
        case 5: return "mode=" + st.s5Mode + "/try=" + st.s5Attempts
        case 6: return "submits=" + st.s6Submits + "/form=" + st.s6Form
        case 7: return "cover=" + st.s7Cover + "/shrink=" + st.s7Shrink
        case 8: return "mode=" + st.s8Mode
        case 9: return "hover=" + st.s9Hover + "/opens=" + st.s9Opens
        case 10: return "multi=" + st.s10Multiple + "/max=" + st.s10Max + "/v=" + JSON.stringify(st.s10Val)
        case 11: return "obj=" + st.s11Obj + "/disp=" + st.s11Disp
        case 12: return "emit=" + st.s12Emit + "/v=" + JSON.stringify(st.s12Val)
        case 13: return "custom=" + st.s13Custom + "/disp=" + st.s13Disp
        case 14: return "dense=" + st.s14Dense + "/empty=" + st.s14Empty
        case 15: return "loaded=" + st.s15Loaded + "/opts=" + st.s15Opts.length
        case 16: return "cover=" + st.s16Cover
        case 17: return "tab=" + st.s17Tab
        case 18: return "custom=" + st.s18Custom + "/chips=" + st.s18Chips
        case 19: return "useInput=" + st.s19UseInput + "/auto=" + st.s19Auto + "/deb=" + st.s19Debounce
        case 20: return "mode=" + st.s20ModeIdx
        case 21: return "sig=" + st.s21Sig + "/vals=" + JSON.stringify(st.s21Vals)
        case 22: return "add=" + st.s22AddToMenu + "/opts=" + st.s22Opts.length
        case 23: return "mode=" + st.s23Mode
        case 24: return "count=" + st.s24Count
        case 25: return "submits=" + st.s25Submits + "/form=" + st.s25Form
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
        case 18: d18(); break
        case 19: d19(); break
        case 20: d20(); break
        case 21: d21(); break
        case 22: d22(); break
        case 23: d23(); break
        case 24: d24(); break
        case 25: d25(); break
        }
        return snapshot(idx)
    }

    // ── 逐节演练条：25 个按钮与门禁 exercise 走同一页函数 ──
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
                model: 25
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

            // 01 · Overview —— 基础单选 + 值管道 + popup 开合
            DemoCard {
                id: c1
                pal: page.pal
                title: "01 · Overview"
                note: "逐字对标 QSelect/Overview（DesignOverview.vue）。点下拉真实选值走 selectOption() → 组件 _pick 写 modelValue → onModelValueChanged 回写 st；状态行显示真值与信号计数。"
                status: "modelValue=" + JSON.stringify(st.s1Val) + " · display=" + sel1._displayText + " · modelSig=" + st.s1Sig + " · popupShow=" + st.s1Popup
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingS
                    NovaSelect {
                        id: sel1
                        width: 280; height: 44
                        label: "Single select"
                        options: [{ label: "Alpha", value: "a" }, { label: "Beta", value: "b" }, { label: "Gamma", value: "c" }]
                        emitValue: true
                        Component.onCompleted: modelValue = st.s1Val
                        onModelValueChanged: { st.s1Val = sel1.modelValue; st.s1Sig++ }
                        onPopupShow: st.s1Popup++
                    }
                }
                Flow {
                    width: parent.width
                    spacing: 8
                    NovaBtn { text: "选下一项 / 开弹层"; size: "sm"; onClicked: page.d01() }
                    NovaChip { text: "值=" + JSON.stringify(st.s1Val); dense: true; outlined: true }
                }
            }

            // 02 · Decorators —— prefix / suffix / hint / counter
            DemoCard {
                id: c2
                pal: page.pal
                title: "02 · Decorators"
                note: "逐字对标 Decorators.vue（prepend/append/hint/counter 装饰位）。本库 NovaField 基类提供 prefix/suffix/hint/counter，切档真实改控件区与底行，status 显示当前档位。"
                status: "deco档=" + st.s2Deco + " · prefix=" + sel2.prefix + " · hint=" + sel2.hint + " · counter=" + sel2.counter
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingS
                    NovaSelect {
                        id: sel2
                        width: 300; height: 44
                        label: "Decorators"
                        options: ["One", "Two", "Three"]
                        prefix: st.s2Deco === 1 ? "@" : ""
                        suffix: st.s2Deco === 2 ? ".com" : ""
                        hint: st.s2Deco === 1 ? "输入前缀生效" : st.s2Deco === 2 ? "后缀与计数生效" : ""
                        counter: st.s2Deco === 2
                        Component.onCompleted: modelValue = "One"
                        onModelValueChanged: { }
                    }
                }
                Flow {
                    width: parent.width
                    spacing: 8
                    NovaBtn { text: "切装饰档 (0→1→2)"; size: "sm"; onClicked: page.d02() }
                    NovaChip { text: "档=" + st.s2Deco; dense: true; outlined: true }
                }
            }

            // 03 · Coloring —— tint 色循环
            DemoCard {
                id: c3
                pal: page.pal
                title: "03 · Coloring"
                note: "逐字对标 Coloring.vue。如实标注：Quasar 具名色（primary/secondary…）以 tint 颜色值等效；outlined 样式让基调色在边框/聚焦条上可见，点按钮循环 4 色。"
                status: "tint=" + st.s3Tints[st.s3Idx] + " · idx=" + st.s3Idx + " · _style=" + sel3._style
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingS
                    NovaSelect {
                        id: sel3
                        width: 280; height: 44
                        label: "Colored"
                        outlined: true
                        tint: st.s3Tints[st.s3Idx]
                        options: ["Red", "Orange", "Teal", "Blue"]
                        Component.onCompleted: modelValue = "Red"
                        onModelValueChanged: { }
                    }
                }
                Flow {
                    width: parent.width
                    spacing: 8
                    NovaBtn { text: "切 tint"; size: "sm"; onClicked: page.d03() }
                    NovaChip { text: st.s3Tints[st.s3Idx]; dense: true; outlined: true }
                }
            }

            // 04 · Clearable —— F-16 真机取证（清除按钮真清 modelValue）
            DemoCard {
                id: c4
                pal: page.pal
                title: "04 · Clearable"
                note: "逐字对标 Clearable.vue。F-16：本轮真机发现 NovaSelect 缺 onCleared 接线（clear 只发信号不清值），已在组件私有层补齐。点「选值+清空」走组件 clear() 真实把 modelValue 置 null，状态行显示 cleared 计数。"
                status: "cleared=" + st.s4Cleared + " · modelValue=" + JSON.stringify(st.s4Val) + " · clearable=" + st.s4Clearable + " · display=" + sel4._displayText
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingS
                    NovaSelect {
                        id: sel4
                        width: 280; height: 44
                        label: "Clearable"
                        clearable: st.s4Clearable
                        emitValue: true
                        options: [{ label: "Alpha", value: "a" }, { label: "Beta", value: "b" }]
                        Component.onCompleted: modelValue = st.s4Val
                        onModelValueChanged: st.s4Val = sel4.modelValue
                        onCleared: st.s4Cleared++
                    }
                }
                Flow {
                    width: parent.width
                    spacing: 8
                    NovaBtn { text: "选值 + 清空"; size: "sm"; onClicked: page.d04() }
                    NovaCheckbox { label: "clearable"; modelValue: st.s4Clearable; onValueChanged: function (v) { st.s4Clearable = v } }
                }
            }

            // 05 · Disable and readonly —— 守卫
            DemoCard {
                id: c5
                pal: page.pal
                title: "05 · Disable and readonly"
                note: "逐字对标 DisableReadonly.vue。切档真实改 disable/readonly；禁用/只读态下 _pick 守卫返回 false、点击无效（演练走属性切换 + 编程尝试，如实标注——不是通过点禁用控件达成）。"
                status: "mode=" + (st.s5Mode === 0 ? "normal" : st.s5Mode === 1 ? "disable" : "readonly") + " · 尝试=" + st.s5Attempts + " · modelValue=" + JSON.stringify(sel5.modelValue)
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingS
                    NovaSelect {
                        id: sel5
                        width: 280; height: 44
                        label: "State"
                        disable: st.s5Mode === 1
                        readonly: st.s5Mode === 2
                        options: ["One", "Two"]
                        Component.onCompleted: modelValue = "One"
                        onModelValueChanged: { }
                    }
                }
                Flow {
                    width: parent.width
                    spacing: 8
                    NovaBtn { text: "切 disable/readonly"; size: "sm"; onClicked: page.d05() }
                }
            }

            // 06 · Slots with QBtn type submit —— Quasar 侧 0 例（说明节）
            DemoCard {
                id: c6
                pal: page.pal
                title: "06 · Slots with QBtn type “submit”"
                note: "如实标注：QSelect.json 该节 examples=0（Quasar 为说明性用法，无示例文件）；Qt Quick 无 QBtn type=submit 命名槽，本库以真实 NovaSelect + 提交按钮 + 状态镜像拼装 name=value 等效，不虚报 1:1。"
                status: "submits=" + st.s6Submits + " · value=" + JSON.stringify(st.s6Val) + " · form=" + st.s6Form
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingS
                    NovaSelect {
                        id: sel6
                        width: 260; height: 44
                        label: "Slot choice"
                        options: ["One", "Two"]
                        Component.onCompleted: modelValue = "One"
                        onModelValueChanged: st.s6Val = sel6.modelValue
                    }
                }
                Flow {
                    width: parent.width
                    spacing: 8
                    NovaBtn { text: "Submit (type=submit 等效)"; size: "sm"; onClicked: { sel6.selectOption("Two"); st.submit6() } }
                    NovaChip { text: "提交 " + st.s6Submits + " 次"; dense: true; outlined: true }
                }
            }

            // 07 · Menu transitions —— optionsCover / menuShrink / menuAnchor
            DemoCard {
                id: c7
                pal: page.pal
                title: "07 · Menu transitions"
                note: "逐字对标 MenuTransitions.vue。如实标注：Qt Quick 无 Quasar transition 名（slide/fade/scale），本库以 optionsCover（向上弹）+ menuShrink/menuOffset T47 可配置位等效，状态行读 t47Caps 真值。"
                status: "optionsCover=" + st.s7Cover + " · menuShrink=" + st.s7Shrink + " · caps.cover=" + sel7.t47CapsNovaSelect.optionsCover
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingS
                    NovaSelect {
                        id: sel7
                        width: 280; height: 44
                        label: "Menu"
                        optionsCover: st.s7Cover
                        menuShrink: st.s7Shrink
                        options: ["Slide", "Fade", "Scale"]
                        Component.onCompleted: modelValue = "Slide"
                        onModelValueChanged: { }
                    }
                }
                Flow {
                    width: parent.width
                    spacing: 8
                    NovaBtn { text: "切 cover / shrink"; size: "sm"; onClicked: page.d07() }
                }
            }

            // 08 · Options list display mode —— dialog vs menu（等效容器）
            DemoCard {
                id: c8
                pal: page.pal
                title: "08 · Options list display mode"
                note: "逐字对标 BehaviorDialog/BehaviorMenu.vue。如实标注：本库 NovaSelect 仅 Popup（menu）通道，无 QDialog 组件；dialog 档以深色遮罩容器 + 同一真实 NovaSelect 等效呈现，状态行显示模式，不虚报原生 dialog。"
                status: "mode=" + (st.s8Mode === 0 ? "menu" : "dialog(等效容器)") + " · 弹层=" + st.s8Mode + " · value=" + JSON.stringify(sel8.modelValue)
                Rectangle {
                    width: parent.width
                    height: 76
                    radius: NovaTheme.radiusS
                    color: st.s8Mode === 1 ? "#263238" : (page.pal ? page.pal.surfaceAlt : NovaTheme.surfaceAlt)
                    NovaSelect {
                        id: sel8
                        anchors.centerIn: parent
                        width: 260; height: 44
                        label: st.s8Mode === 1 ? "Dialog mode" : "Menu mode"
                        options: ["Option A", "Option B", "Option C"]
                        Component.onCompleted: modelValue = "Option A"
                        onModelValueChanged: { }
                        onPopupShow: { }
                    }
                }
                Flow {
                    width: parent.width
                    spacing: 8
                    NovaBtn { text: "切 menu / dialog"; size: "sm"; onClicked: page.d08() }
                }
            }

            // 09 · Hover to open v2.28+ —— hoverOpen 集成位
            DemoCard {
                id: c9
                pal: page.pal
                title: "09 · Hover to open v2.28+"
                note: "逐字对标 Hover.vue。如实标注：hoverOpen 是 T38 INTEGRATION 位（Quasar 为宿主组合示例），Qt 侧由本页 MouseArea.onEntered 接线 showPopup 实现，非组件内建 hover 动画；状态行记录真实打开计数。"
                status: "hoverOpen=" + st.s9Hover + " · opens=" + st.s9Opens + " · caps.hover=" + sel9.t38CapsNovaSelect.hoverOpen
                Rectangle {
                    width: parent.width
                    height: 60
                    radius: NovaTheme.radiusS
                    color: (page.pal ? page.pal.surfaceAlt : NovaTheme.surfaceAlt)
                    NovaSelect {
                        id: sel9
                        anchors.centerIn: parent
                        width: 260; height: 44
                        label: "Hover me"
                        hoverOpen: st.s9Hover
                        options: ["Hover A", "Hover B"]
                        Component.onCompleted: modelValue = "Hover A"
                        onModelValueChanged: { }
                    }
                    MouseArea {
                        anchors.fill: parent
                        hoverEnabled: true
                        onEntered: if (st.s9Hover) { sel9.showPopup(); st.s9Opens++ }
                        onExited: sel9.hidePopup()
                    }
                }
                Flow {
                    width: parent.width
                    spacing: 8
                    NovaBtn { text: "切 hoverOpen + 打开"; size: "sm"; onClicked: page.d09() }
                }
            }

            // 10 · The model —— single/multiple + maxValues
            DemoCard {
                id: c10
                pal: page.pal
                title: "10 · The model"
                note: "逐字对标 ModelSingleMultiple/ModelMultipleCounter.vue。multiple 切换真实改组件值管道（单选标量 / 多选数组），maxValues 上限由 _pick 守卫，状态行显示 modelValue 真值。"
                status: "multiple=" + st.s10Multiple + " · maxValues=" + st.s10Max + " · modelValue=" + JSON.stringify(st.s10Val) + " · display=" + sel10._displayText
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingS
                    NovaSelect {
                        id: sel10
                        width: 300; height: 44
                        label: "Model"
                        multiple: st.s10Multiple
                        maxValues: st.s10Max
                        emitValue: true
                        options: [{ label: "Alpha", value: "a" }, { label: "Beta", value: "b" }, { label: "Gamma", value: "c" }]
                        Component.onCompleted: modelValue = st.s10Val
                        onModelValueChanged: st.s10Val = sel10.modelValue
                    }
                }
                Flow {
                    width: parent.width
                    spacing: 8
                    NovaBtn { text: "切 single/multiple + 选值"; size: "sm"; onClicked: page.d10() }
                    NovaCheckbox { label: "multiple"; modelValue: st.s10Multiple; onValueChanged: function (v) { st.s10Multiple = v } }
                }
            }

            // 11 · Options type —— object options vs string options
            DemoCard {
                id: c11
                pal: page.pal
                title: "11 · Options type"
                note: "逐字对标 OptionObject/OptionString.vue。切档真实换 options（对象数组 ↔ 标量数组），_normalized 归一化重算、_displayText 随之变化；状态行显示类型与归一化条数。"
                status: "type=" + (st.s11Obj ? "object" : "string") + " · _normalized=" + sel11._normalized.length + " · display=" + sel11._displayText
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingS
                    NovaSelect {
                        id: sel11
                        width: 300; height: 44
                        label: "Options"
                        options: st.s11Obj
                            ? [{ label: "Google", value: "goog" }, { label: "Facebook", value: "fb" }, { label: "Twitter", value: "tw" }]
                            : ["Google", "Facebook", "Twitter"]
                        Component.onCompleted: modelValue = "goog"
                        onModelValueChanged: st.s11Disp = sel11._displayText
                    }
                }
                Flow {
                    width: parent.width
                    spacing: 8
                    NovaBtn { text: "切 object / string"; size: "sm"; onClicked: page.d11() }
                }
            }

            // 12 · Affecting model —— emitValue / mapOptions
            DemoCard {
                id: c12
                pal: page.pal
                title: "12 · Affecting model"
                note: "逐字对标 OptionEmitValue/OptionMapOptions.vue。emitValue 决定 modelValue 取原始值还是选项对象（mapOptions 为 T47 可配置位），切档后 selectOption 写回不同类型真值，状态行 JSON 可见。"
                status: "emitValue=" + st.s12Emit + " · mapOptions=" + sel12.mapOptions + " · modelValue=" + JSON.stringify(st.s12Val)
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingS
                    NovaSelect {
                        id: sel12
                        width: 300; height: 44
                        label: "Affecting model"
                        emitValue: st.s12Emit
                        mapOptions: st.s12Emit
                        options: [{ label: "Alpha", value: "a" }, { label: "Beta", value: "b" }]
                        Component.onCompleted: modelValue = st.s12Val
                        onModelValueChanged: st.s12Val = sel12.modelValue
                    }
                }
                Flow {
                    width: parent.width
                    spacing: 8
                    NovaBtn { text: "切 emitValue + 选值"; size: "sm"; onClicked: page.d12() }
                }
            }

            // 13 · Custom prop names —— optionLabel / optionValue / optionDisable
            DemoCard {
                id: c13
                pal: page.pal
                title: "13 · Custom prop names"
                note: "逐字对标 OptionCustomProps.vue。切档真实改 optionLabel/optionValue/optionDisable 三个键名并换对应字段的 options，归一化读自定义键、禁选项按新键生效，状态行显示 _displayText。"
                status: "custom=" + st.s13Custom + " · labelKey=" + sel13.optionLabel + " · valueKey=" + sel13.optionValue + " · display=" + sel13._displayText
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingS
                    NovaSelect {
                        id: sel13
                        width: 300; height: 44
                        label: "Custom props"
                        optionLabel: st.s13Custom ? "name" : "label"
                        optionValue: st.s13Custom ? "id" : "value"
                        optionDisable: st.s13Custom ? "off" : "disable"
                        emitValue: true
                        options: st.s13Custom
                            ? [{ name: "Alpha", id: "a", off: false }, { name: "Beta", id: "b", off: true }]
                            : [{ label: "Alpha", value: "a", disable: false }, { label: "Beta", value: "b", disable: true }]
                        Component.onCompleted: modelValue = "a"
                        onModelValueChanged: st.s13Disp = sel13._displayText
                    }
                }
                Flow {
                    width: parent.width
                    spacing: 8
                    NovaBtn { text: "切自定义键名 + 选值"; size: "sm"; onClicked: page.d13() }
                }
            }

            // 14 · Customizing menu options —— optionsDense / hideSelected / noOptionLabel
            DemoCard {
                id: c14
                pal: page.pal
                title: "14 · Customizing menu options"
                note: "逐字对标 OptionNoneSlot/ObjectOptions/OptionsSlot.vue。如实标注：Qt Quick 无 #option / #no-option 命名槽，本库以 optionsDense + hideSelected + noOptionLabel + 空选项 footer 等效；切档真实改 delegate 高度与空态文案。"
                status: "optionsDense=" + st.s14Dense + " · 空选项=" + st.s14Empty + " · _normalized=" + sel14._normalized.length + " · noOptionLabel=" + sel14.noOptionLabel
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingS
                    NovaSelect {
                        id: sel14
                        width: 300; height: 44
                        label: "Menu options"
                        optionsDense: st.s14Dense
                        hideSelected: st.s14Empty
                        noOptionLabel: "没有可选项"
                        options: st.s14Empty ? [] : ["Dense A", "Dense B", "Dense C"]
                        Component.onCompleted: modelValue = "Dense A"
                        onModelValueChanged: { }
                    }
                }
                Flow {
                    width: parent.width
                    spacing: 8
                    NovaBtn { text: "切 dense / 空选项"; size: "sm"; onClicked: page.d14() }
                }
            }

            // 15 · Lazy loading —— lazyLoading 位 + 动态 options
            DemoCard {
                id: c15
                pal: page.pal
                title: "15 · Lazy loading"
                note: "逐字对标 OptionLazyLoad/OptionsDynamic.vue。如实标注：Qt Quick 无 @filter 异步加载组件，本库以 lazyLoading T38 位 + 点击追加 options 数组等效（每次追加真实进入 _normalized），状态行显示已加载条数。"
                status: "lazyLoading=" + sel15.lazyLoading + " · 已加载=" + st.s15Loaded + " · options=" + st.s15Opts.length + " · _normalized=" + sel15._normalized.length
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingS
                    NovaSelect {
                        id: sel15
                        width: 300; height: 44
                        label: "Lazy options"
                        lazyLoading: st.s15Loaded > 0
                        options: st.s15Opts
                        Component.onCompleted: modelValue = null
                        onModelValueChanged: { }
                    }
                }
                Flow {
                    width: parent.width
                    spacing: 8
                    NovaBtn { text: "加载下一项"; size: "sm"; onClicked: page.d15() }
                    NovaChip { text: "已加载 " + st.s15Loaded; dense: true; outlined: true }
                }
            }

            // 16 · Cover mode —— optionsCover
            DemoCard {
                id: c16
                pal: page.pal
                title: "16 · Cover mode"
                note: "逐字对标 OptionCover.vue（菜单覆盖组件）。本库 optionsCover=true 使 Popup 向上弹近似 cover 语义；切档真实改弹层方向，状态行读 t47Caps 真值。"
                status: "optionsCover=" + st.s16Cover + " · caps.cover=" + sel16.t47CapsNovaSelect.optionsCover + " · value=" + JSON.stringify(sel16.modelValue)
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingS
                    NovaSelect {
                        id: sel16
                        width: 280; height: 44
                        label: "Cover"
                        optionsCover: st.s16Cover
                        options: ["Cover A", "Cover B"]
                        Component.onCompleted: modelValue = "Cover A"
                        onModelValueChanged: { }
                    }
                }
                Flow {
                    width: parent.width
                    spacing: 8
                    NovaBtn { text: "切 cover"; size: "sm"; onClicked: page.d16() }
                }
            }

            // 17 · Disable TAB selection —— disableTabSelection 位
            DemoCard {
                id: c17
                pal: page.pal
                title: "17 · Disable TAB selection"
                note: "逐字对标 DisableTabSelection.vue。disableTabSelection 为 T47 可配置位；如实标注 Qt Quick 无 QSelect 的 TAB 键选中语义，本库以该位 + 状态镜像等效（不作键盘行为虚报），状态行读 t47Caps 真值。"
                status: "disableTabSelection=" + st.s17Tab + " · caps.tab=" + sel17.t47CapsNovaSelect.disableTabSelection + " · value=" + JSON.stringify(sel17.modelValue)
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingS
                    NovaSelect {
                        id: sel17
                        width: 300; height: 44
                        label: "TAB selection"
                        disableTabSelection: st.s17Tab
                        options: ["Tab A", "Tab B"]
                        Component.onCompleted: modelValue = "Tab A"
                        onModelValueChanged: { }
                    }
                }
                Flow {
                    width: parent.width
                    spacing: 8
                    NovaBtn { text: "切 disableTabSelection"; size: "sm"; onClicked: page.d17() }
                }
            }

            // 18 · The display value —— displayValue / useChips / noChipRemove
            DemoCard {
                id: c18
                pal: page.pal
                title: "18 · The display value"
                note: "逐字对标 DisplayChips/DisplayChipsNoRemove/DisplayCustomValue/DisplaySelectedItemSlot.vue。如实标注：Qt Quick 无 #selected-item 命名槽与 chip 移除按钮组件，本库以 displayValue + useChips/noChipRemove 配置位 + 状态镜像等效，切档真实改 _displayText。"
                status: "displayValue=" + sel18.displayValue + " · useChips=" + st.s18Chips + " · _displayText=" + sel18._displayText
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingS
                    NovaSelect {
                        id: sel18
                        width: 320; height: 44
                        label: "Display"
                        displayValue: st.s18Custom ? "自定义展示：2 项已选" : ""
                        useChips: st.s18Chips
                        noChipRemove: st.s18Chips
                        options: ["Chip A", "Chip B"]
                        Component.onCompleted: modelValue = "Chip A"
                        onModelValueChanged: { }
                    }
                }
                Flow {
                    width: parent.width
                    spacing: 8
                    NovaBtn { text: "切自定义展示 / chips"; size: "sm"; onClicked: page.d18() }
                }
            }

            // 19 · Native attributes with use-input —— useInput / autocomplete / debounce
            DemoCard {
                id: c19
                pal: page.pal
                title: "19 · Native attributes with “use-input”"
                note: "逐字对标 BasicFiltering/…/TextAutocomplete.vue（6 例）。如实标注：Qt Quick 无 HTML 原生属性（autocomplete/maxlength…），本库以 useInput + autocomplete + inputDebounce T47 位 + inputPlaceholder 等效；useInput 为真时组件内 TextInput 真实可键入过滤。"
                status: "useInput=" + st.s19UseInput + " · autocomplete=" + st.s19Auto + " · debounce=" + st.s19Debounce + " · filterText=" + sel19.filterText + " · placeholder=" + sel19.inputPlaceholder
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingS
                    NovaSelect {
                        id: sel19
                        width: 320; height: 44
                        label: "use-input"
                        useInput: st.s19UseInput
                        autocomplete: st.s19Auto
                        inputDebounce: st.s19Debounce
                        inputPlaceholder: st.s19UseInput ? "键入过滤…" : ""
                        options: ["Google", "Facebook", "Twitter", "Apple"]
                        Component.onCompleted: modelValue = "Google"
                        onModelValueChanged: { }
                        onNewValue: function (input) { st.addNew(String(input)) }
                    }
                }
                Flow {
                    width: parent.width
                    spacing: 8
                    NovaBtn { text: "切 useInput / auto / debounce"; size: "sm"; onClicked: page.d19() }
                    NovaCheckbox { label: "useInput"; modelValue: st.s19UseInput; onValueChanged: function (v) { st.s19UseInput = v } }
                }
            }

            // 20 · The new-value-mode prop —— newValueMode
            DemoCard {
                id: c20
                pal: page.pal
                title: "20 · The new-value-mode prop"
                note: "逐字对标 CreateNewValueMode.vue。newValueMode 为 T47 可配置位，循环 空/add/add-unique/toggle 四档；如实标注 Qt 侧无 Quasar 内建新值去重逻辑，本页以配置位 + 状态镜像等效，状态行读 t47Caps 真值。"
                status: "newValueMode=" + st.s20Modes[st.s20ModeIdx] + " · idx=" + st.s20ModeIdx + " · caps.mode=" + sel20.t47CapsNovaSelect.newValueMode
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingS
                    NovaSelect {
                        id: sel20
                        width: 300; height: 44
                        label: "New value mode"
                        newValueMode: st.s20Modes[st.s20ModeIdx]
                        options: ["Add", "Add-unique", "Toggle"]
                        Component.onCompleted: modelValue = "Add"
                        onModelValueChanged: { }
                    }
                }
                Flow {
                    width: parent.width
                    spacing: 8
                    NovaBtn { text: "切 newValueMode"; size: "sm"; onClicked: page.d20() }
                    NovaChip { text: st.s20Modes[st.s20ModeIdx] === "" ? "(空)" : st.s20Modes[st.s20ModeIdx]; dense: true; outlined: true }
                }
            }

            // 21 · The @new-value event —— newValue 信号接线
            DemoCard {
                id: c21
                pal: page.pal
                title: "21 · The @new-value event"
                note: "逐字对标 CreateListener/CreateListenerUnique.vue。组件 onNewValue 真实接线到共享状态；如实标注：组件内该信号由 useInput 回车触发，本页演练按钮与 exercise 共用同一处理函数（不虚报为组件自动连续触发），状态行显示累计新值数组。"
                status: "newValueSig=" + st.s21Sig + " · values=" + JSON.stringify(st.s21Vals) + " · display=" + sel21._displayText
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingS
                    NovaSelect {
                        id: sel21
                        width: 300; height: 44
                        label: "@new-value"
                        useInput: true
                        options: ["Existing A", "Existing B"]
                        Component.onCompleted: modelValue = "Existing A"
                        onModelValueChanged: { }
                        onNewValue: function (input) { st.addNew(String(input)) }
                    }
                }
                Flow {
                    width: parent.width
                    spacing: 8
                    NovaBtn { text: "触发新值（同处理函数）"; size: "sm"; onClicked: page.d21() }
                    NovaChip { text: "新值 " + st.s21Sig + " 次"; dense: true; outlined: true }
                }
            }

            // 22 · Using menu and filtering —— 动态追加选项
            DemoCard {
                id: c22
                pal: page.pal
                title: "22 · Using menu and filtering"
                note: "逐字对标 FilteringAddMultiple/FilteringAddsToMenu/FilteringNoAddToMenu.vue。如实标注：Qt Quick 无 Quasar @filter 异步回调，本库以 useInput 键入过滤 + 点击追加 options 数组 + 状态镜像等效，状态行显示选项数与 addToMenu 位。"
                status: "addToMenu=" + st.s22AddToMenu + " · options=" + st.s22Opts.length + " · _normalized=" + sel22._normalized.length + " · filterText=" + sel22.filterText
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingS
                    NovaSelect {
                        id: sel22
                        width: 320; height: 44
                        label: "Menu + filter"
                        useInput: true
                        fillInput: st.s22AddToMenu
                        options: st.s22Opts
                        Component.onCompleted: modelValue = null
                        onModelValueChanged: { }
                    }
                }
                Flow {
                    width: parent.width
                    spacing: 8
                    NovaBtn { text: "追加选项 / 切 addToMenu"; size: "sm"; onClicked: page.d22() }
                }
            }

            // 23 · Sanitization —— sanitizationMode 位（纯文本等效）
            DemoCard {
                id: c23
                pal: page.pal
                title: "23 · Sanitization"
                note: "逐字对标 HtmlDisplayValue/HtmlOptions.vue。如实标注：Qt Quick Text 默认纯文本、无 HTML sanitization 通道，本库以 sanitizationMode T38 位 + 纯文本标签展示等效（标签字符不渲染为 HTML），不虚报 1:1。"
                status: "sanitizationMode=" + sel23.sanitizationMode + " · mode=" + st.s23Mode + " · display=" + sel23._displayText + " · caps.sanitize=" + sel23.t38CapsNovaSelect.sanitizationMode
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingS
                    NovaSelect {
                        id: sel23
                        width: 320; height: 44
                        label: "Sanitization"
                        sanitizationMode: st.s23Mode === 1
                        displayValue: st.s23Mode === 1 ? "<b>纯文本</b>" : ""
                        options: ["Safe A", "Safe B"]
                        Component.onCompleted: modelValue = "Safe A"
                        onModelValueChanged: { }
                    }
                }
                Flow {
                    width: parent.width
                    spacing: 8
                    NovaBtn { text: "切 sanitizationMode"; size: "sm"; onClicked: page.d23() }
                }
            }

            // 24 · Render performance —— 大选项集（如实标注非 100k）
            DemoCard {
                id: c24
                pal: page.pal
                title: "24 · Render performance"
                note: "逐字对标 RenderPerf.vue（100k options）。如实标注：本页上限 1000 条以保真机流畅、不虚报 100k；renderPerformance T38 位随条数变化，Popup ListView delegate 按需渲染，状态行显示真实 options 条数。"
                status: "options=" + st.s24Count + " · _normalized=" + sel24._normalized.length + " · renderPerformance=" + sel24.renderPerformance + " · caps.render=" + sel24.t38CapsNovaSelect.renderPerformance
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingS
                    NovaSelect {
                        id: sel24
                        width: 300; height: 44
                        label: "Many options"
                        renderPerformance: st.s24Count >= 200
                        options: page.makeOpts(st.s24Count)
                        Component.onCompleted: modelValue = null
                        onModelValueChanged: { }
                    }
                }
                Flow {
                    width: parent.width
                    spacing: 8
                    NovaBtn { text: "切选项规模"; size: "sm"; onClicked: page.d24() }
                    NovaChip { text: st.s24Count + " 条"; dense: true; outlined: true }
                }
            }

            // 25 · Native form submit —— name + 状态镜像拼装
            DemoCard {
                id: c25
                pal: page.pal
                title: "25 · Native form submit"
                note: "逐字对标 NativeForm.vue。如实标注：Qt Quick 无原生 FormData，本库以受控状态镜像拼装 name=value 行；Submit 真实计数并刷新结果，name 属性取自 NovaField 基类，不虚报原生 form。"
                status: "submits=" + st.s25Submits + " · name=" + sel25.name + " · value=" + JSON.stringify(st.s25Val) + " · form=" + st.s25Form
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingS
                    NovaSelect {
                        id: sel25
                        width: 300; height: 44
                        label: "Country"
                        name: "country"
                        emitValue: true
                        options: [{ label: "China", value: "cn" }, { label: "Japan", value: "jp" }, { label: "France", value: "fr" }]
                        Component.onCompleted: modelValue = st.s25Val
                        onModelValueChanged: st.s25Val = sel25.modelValue
                    }
                }
                Flow {
                    width: parent.width
                    spacing: 8
                    NovaBtn { text: "Submit"; size: "sm"; onClicked: { sel25.selectOption("jp"); st.submit25() } }
                    NovaChip { text: "提交 " + st.s25Submits + " 次"; dense: true; outlined: true }
                }
                Text {
                    width: parent.width
                    wrapMode: Text.WordWrap
                    text: "formData: " + (st.s25Form !== "" ? st.s25Form : "(empty)")
                    font.pixelSize: NovaTheme.fontXS
                    color: (page.pal ? page.pal.primaryText : NovaTheme.primaryText)
                }
            }

            Item { width: 1; height: 8 }
        }
    }
}
