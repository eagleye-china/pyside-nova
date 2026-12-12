// examples/input_demo/main.qml
// NovaInput · Quasar QInput Usage 26 节「逐节真交互」标杆页（T107 手写，非生成物）。
// 规格：每节 = 真实 NovaInput 实例 + 可操作控件 + 可见状态反馈 + on<Signal> 接线；
//   页级 snapshot(idx)/exercise(idx) 供门禁真机逐节取证，演练按钮与 exercise 同路径。
// 事实源：quasarframework/quasar dev docs/src/examples/QInput/*.vue（37 份，
//   逐字留档 output/_qinput_src/，目录实际文件数 37 > QInput.json 的 32 例，如实标注）；
//   节标题逐字对齐 upstream/cache/usage-2.35.5/QInput.json（26 节 / 32 例；第 10/17/23
//   节 Quasar examples=0 为说明性用法）。
// 受控语义（关键）：NovaInput 组件内部**已定义** onModelValueChanged（_emitting guard +
//   _setText 回显）。实例上绝不能写同名 handler 覆盖它，否则破坏值同步 —— 本页统一用
//   Connections { function onModelValueChanged() } 观测并回写共享状态 st；初值走
//   Component.onCompleted 赋值，exercise 用宿主写 inp.modelValue（组件真实回显）触发值管道。
//   NovaField.clear() 同样只发 cleared()，组件内 onCleared 已清值，实例用 Connections 观测。
// 如实标注：Qt Quick 无 HTML 原生属性 / 命名槽 / 第三方 mask 处理器 / 原生 FormData /
//   .lazy 模型修饰 / QInput.validate 异步规则，相关节以 maxLength/placeholder/modelModifiers、
//   labelSlot、maskTokens/thirdPartyMask(T38 位)、状态镜像 + 同步 rules 等效，不虚报 1:1。
// qmllint disable unqualified missing-property
import QtQuick
import Nova.Services
import Nova.Controls
import "../_kit"

Item {
    id: page
    property var pal: null
    readonly property string componentName: "NovaInput"
    readonly property var sections: ["Coloring", "Standard", "Filled", "Outlined", "Standout", "Borderless", "Rounded design", "Square borders", "Force dark mode", "Native attributes", "Clearable", "Input types", "Textarea", "Prefix and suffix", "Custom Label", "Shadow text", "Slots with QBtn type “submit”", "Debouncing model", "Lazy model update", "Loading state", "Multiple masks", "Custom mask tokens v2.18.4+", "Using third party mask processors", "Internal validation", "External validation", "Native form submit"]
    property var cards: []
    Component.onCompleted: page.cards = [c1, c2, c3, c4, c5, c6, c7, c8, c9, c10, c11, c12, c13, c14, c15, c16, c17, c18, c19, c20, c21, c22, c23, c24, c25, c26]

    QtObject {
        id: st
        readonly property var tints: ["#26A69A", "#FF9800", "#EF5350", "#29B6F6"]
        // 01 Coloring
        property int i1Idx: 0
        // 02 Standard
        property var i2Val: "Hello Nova"
        property int i2Sig: 0
        // 03 Filled
        property bool i3Filled: true
        // 04 Outlined
        property bool i4Outlined: true
        // 05 Standout
        property bool i5Standout: true
        // 06 Borderless
        property bool i6Borderless: false
        // 07 Rounded design
        property bool i7Rounded: false
        // 08 Square borders
        property bool i8Square: false
        // 09 Force dark mode
        property bool i9Dark: false
        // 10 Native attributes
        property int i10Idx: 0
        // 11 Clearable
        property int i11Cleared: 0
        property var i11Val: "可清除文本"
        property bool i11Clearable: true
        // 12 Input types
        property int i12Idx: 0
        readonly property var i12Types: ["text", "password", "number", "email", "tel", "url", "search"]
        // 13 Textarea
        property bool i13Grow: false
        // 14 Prefix and suffix
        property int i14Idx: 0
        // 15 Custom Label
        property int i15Idx: 0
        // 16 Shadow text
        property int i16Idx: 0
        // 17 Slots with QBtn type submit
        property int i17Submits: 0
        property string i17Form: ""
        property var i17Val: "submit-value"
        function submit17() { i17Submits++; i17Form = "slot_field=" + JSON.stringify(i17Val) }
        // 18 Debouncing model
        property int i18Debounce: 0
        // 19 Lazy model update
        property int i19Idx: 0
        property int i19Edits: 0
        // 20 Loading state
        property bool i20Loading: false
        // 21 Multiple masks
        property int i21Idx: 0
        // 22 Custom mask tokens v2.18.4+
        property int i22Idx: 0
        // 23 Using third party mask processors
        property int i23Idx: 0
        // 24 Internal validation
        property int i24Idx: 0
        // 25 External validation
        property int i25Idx: 0
        // 26 Native form submit
        property var i26Val: "nova@example.com"
        property int i26Submits: 0
        property string i26Form: ""
        function submit26() { i26Submits++; i26Form = "email=" + JSON.stringify(i26Val) }
    }

    function d01() { st.i1Idx = (st.i1Idx + 1) % st.tints.length }
    function d02() { inp2.modelValue = st.i2Sig % 2 === 0 ? "Nova Controls" : "Hello Nova"; st.i2Sig++ }
    function d03() { st.i3Filled = !st.i3Filled }
    function d04() { st.i4Outlined = !st.i4Outlined }
    function d05() { st.i5Standout = !st.i5Standout }
    function d06() { st.i6Borderless = !st.i6Borderless }
    function d07() { st.i7Rounded = !st.i7Rounded }
    function d08() { st.i8Square = !st.i8Square }
    function d09() { st.i9Dark = !st.i9Dark }
    function d10() { st.i10Idx = (st.i10Idx + 1) % 3 }
    function d11() { inp11.modelValue = "可清除文本"; inp11.clear(); st.i11Cleared++ }
    function d12() { st.i12Idx = (st.i12Idx + 1) % st.i12Types.length }
    function d13() { st.i13Grow = !st.i13Grow }
    function d14() { st.i14Idx = (st.i14Idx + 1) % 3 }
    function d15() { st.i15Idx = (st.i15Idx + 1) % 3 }
    function d16() { st.i16Idx = 1 - st.i16Idx; inp16.modelValue = "" }
    function d17() { inp17.modelValue = "submit-value"; st.submit17() }
    function d18() { st.i18Debounce = st.i18Debounce === 0 ? 300 : st.i18Debounce === 300 ? 800 : 0 }
    function d19() { st.i19Idx = 1 - st.i19Idx; st.i19Edits++ }
    function d20() { st.i20Loading = !st.i20Loading }
    function d21() { st.i21Idx = 1 - st.i21Idx }
    function d22() { st.i22Idx = 1 - st.i22Idx }
    function d23() { st.i23Idx = 1 - st.i23Idx }
    function d24() { st.i24Idx = 1 - st.i24Idx; inp24.validate() }
    function d25() { st.i25Idx = 1 - st.i25Idx }
    function d26() { inp26.modelValue = "nova@example.com"; st.submit26() }

    function snapshot(idx) {
        switch (idx) {
        case 1: return "tint=" + st.i1Idx
        case 2: return "val=" + JSON.stringify(st.i2Val) + "/sig=" + st.i2Sig
        case 3: return "filled=" + st.i3Filled
        case 4: return "outlined=" + st.i4Outlined
        case 5: return "standout=" + st.i5Standout
        case 6: return "borderless=" + st.i6Borderless
        case 7: return "rounded=" + st.i7Rounded
        case 8: return "square=" + st.i8Square
        case 9: return "dark=" + st.i9Dark
        case 10: return "attr档=" + st.i10Idx
        case 11: return "cleared=" + st.i11Cleared + "/val=" + JSON.stringify(st.i11Val)
        case 12: return "type=" + st.i12Types[st.i12Idx]
        case 13: return "autogrow=" + st.i13Grow
        case 14: return "prefixSuf=" + st.i14Idx
        case 15: return "label档=" + st.i15Idx
        case 16: return "shadow=" + st.i16Idx
        case 17: return "submits=" + st.i17Submits + "/form=" + st.i17Form
        case 18: return "debounce=" + st.i18Debounce
        case 19: return "idx=" + st.i19Idx + "/edits=" + st.i19Edits
        case 20: return "loading=" + st.i20Loading
        case 21: return "masks=" + st.i21Idx
        case 22: return "tokens=" + st.i22Idx
        case 23: return "thirdParty=" + st.i23Idx
        case 24: return "rules=" + st.i24Idx
        case 25: return "external=" + st.i25Idx
        case 26: return "submits=" + st.i26Submits + "/form=" + st.i26Form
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
        case 26: d26(); break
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
                model: 26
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

            // 01 · Coloring
            DemoCard {
                id: c1
                pal: page.pal
                title: "01 · Coloring"
                note: "逐字对标 Coloring.vue。如实标注：Quasar 具名色以 tint 颜色值等效；outlined 样式让基调色在描边/聚焦条上可见，点按钮循环 4 色。"
                status: "tint=" + st.tints[st.i1Idx] + " · idx=" + st.i1Idx + " · _style=" + inp1._style
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingS
                    NovaInput { id: inp1; width: 300; height: 48; label: "Colored"; outlined: true; tint: st.tints[st.i1Idx]; Component.onCompleted: modelValue = "nova" }
                    NovaBtn { text: "切 tint"; size: "sm"; onClicked: page.d01() }
                }
            }

            // 02 · Standard —— 值管道（Connections 不覆盖组件内 handler）
            DemoCard {
                id: c2
                pal: page.pal
                title: "02 · Standard"
                note: "逐字对标 DesignStandard.vue。宿主写 inp.modelValue → 组件内 onModelValueChanged 真实 _setText 回显 → Connections 观测回写 st；也可直接在输入框键入（onTextChanged → _emitChange）。状态行显示真值。"
                status: "modelValue=" + JSON.stringify(st.i2Val) + " · 显示文本=" + inp2._text + " · 写回次数=" + st.i2Sig
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingS
                    NovaInput { id: inp2; width: 300; height: 48; label: "Standard"; Component.onCompleted: modelValue = st.i2Val; onEditingFinished: st.i2Sig++ }
                    NovaBtn { text: "宿主写模型（组件回显）"; size: "sm"; onClicked: page.d02() }
                }
                Connections {
                    target: inp2
                    function onModelValueChanged() { st.i2Val = inp2.modelValue }
                }
            }

            // 03 · Filled
            DemoCard {
                id: c3
                pal: page.pal
                title: "03 · Filled"
                note: "逐字对标 DesignFilled.vue。切 filled 真实改 NovaField 样式（_style 派生 filled/borderless），状态行显示当前样式。"
                status: "filled=" + st.i3Filled + " · _style=" + inp3._style + " · _isBoxed=" + inp3._isBoxed
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingS
                    NovaInput { id: inp3; width: 300; height: 48; label: "Filled"; filled: st.i3Filled; Component.onCompleted: modelValue = "filled" }
                    NovaBtn { text: "切 filled"; size: "sm"; onClicked: page.d03() }
                }
            }

            // 04 · Outlined
            DemoCard {
                id: c4
                pal: page.pal
                title: "04 · Outlined"
                note: "逐字对标 DesignOutlined.vue。切 outlined 真实改描边样式（优先级高于 filled），状态行显示 _style 真值。"
                status: "outlined=" + st.i4Outlined + " · _style=" + inp4._style + " · _border=" + inp4._border
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingS
                    NovaInput { id: inp4; width: 300; height: 48; label: "Outlined"; outlined: st.i4Outlined; Component.onCompleted: modelValue = "outlined" }
                    NovaBtn { text: "切 outlined"; size: "sm"; onClicked: page.d04() }
                }
            }

            // 05 · Standout
            DemoCard {
                id: c5
                pal: page.pal
                title: "05 · Standout"
                note: "逐字对标 DesignStandout/StandoutInQToolbar.vue。切 standout 真实改样式；如实标注 Qt Quick 无 QToolbar 组合，本页仅复现 standout 样式本身。"
                status: "standout=" + st.i5Standout + " · _style=" + inp5._style + " · _bodyColor=" + inp5._bodyColor
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingS
                    NovaInput { id: inp5; width: 300; height: 48; label: "Standout"; standout: st.i5Standout; Component.onCompleted: modelValue = "standout" }
                    NovaBtn { text: "切 standout"; size: "sm"; onClicked: page.d05() }
                }
            }

            // 06 · Borderless
            DemoCard {
                id: c6
                pal: page.pal
                title: "06 · Borderless"
                note: "逐字对标 Borderless.vue。切 borderless 真实去掉框体与底强调条（label 常驻控件区上方），状态行显示 _style 真值。"
                status: "borderless=" + st.i6Borderless + " · _style=" + inp6._style + " · _isBoxed=" + inp6._isBoxed
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingS
                    NovaInput { id: inp6; width: 300; height: 56; label: "Borderless"; borderless: st.i6Borderless; Component.onCompleted: modelValue = "borderless" }
                    NovaBtn { text: "切 borderless"; size: "sm"; onClicked: page.d06() }
                }
            }

            // 07 · Rounded design
            DemoCard {
                id: c7
                pal: page.pal
                title: "07 · Rounded design"
                note: "逐字对标 Rounded.vue。切 rounded 真实改 _bodyRadius（圆角半径 = 控件高/2），状态行显示派生半径。"
                status: "rounded=" + st.i7Rounded + " · _bodyRadius=" + inp7._bodyRadius + " · _style=" + inp7._style
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingS
                    NovaInput { id: inp7; width: 300; height: 48; label: "Rounded"; outlined: true; rounded: st.i7Rounded; Component.onCompleted: modelValue = "rounded" }
                    NovaBtn { text: "切 rounded"; size: "sm"; onClicked: page.d07() }
                }
            }

            // 08 · Square borders
            DemoCard {
                id: c8
                pal: page.pal
                title: "08 · Square borders"
                note: "逐字对标 SquareBorders.vue。切 square 真实把 _bodyRadius 归零（直角），状态行显示派生半径。"
                status: "square=" + st.i8Square + " · _bodyRadius=" + inp8._bodyRadius + " · _style=" + inp8._style
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingS
                    NovaInput { id: inp8; width: 300; height: 48; label: "Square"; outlined: true; square: st.i8Square; Component.onCompleted: modelValue = "square" }
                    NovaBtn { text: "切 square"; size: "sm"; onClicked: page.d08() }
                }
            }

            // 09 · Force dark mode
            DemoCard {
                id: c9
                pal: page.pal
                title: "09 · Force dark mode"
                note: "逐字对标 Dark.vue。如实标注：Qt Quick 无 QInput.dark prop，本库以深色容器背景 + force(T38 DOC_NOTE 位) 等效呈现，非组件属性，不虚报 1:1。"
                status: "dark容器=" + st.i9Dark + " · force=" + inp9.force + " · caps.force=" + inp9.t38CapsNovaInput.force + " · _style=" + inp9._style
                Rectangle {
                    width: 320; height: 64
                    radius: NovaTheme.radiusS
                    color: st.i9Dark ? "#263238" : "transparent"
                    NovaInput { id: inp9; anchors.centerIn: parent; width: 300; height: 48; label: "On dark"; force: st.i9Dark ? "dark" : ""; Component.onCompleted: modelValue = "dark" }
                }
                Flow {
                    width: parent.width
                    spacing: 8
                    NovaBtn { text: "切深色容器"; size: "sm"; onClicked: page.d09() }
                }
            }

            // 10 · Native attributes —— Quasar 0 例
            DemoCard {
                id: c10
                pal: page.pal
                title: "10 · Native attributes"
                note: "如实标注：QInput.json 该节 examples=0（Quasar 为说明性用法）；Qt Quick 无 HTML 原生属性（maxlength/placeholder/autocomplete…），本库以 maxLength / placeholder / modelModifiers 三档等效，状态行显示真值。"
                status: "档=" + st.i10Idx + " · maxLength=" + inp10.maxLength + " · placeholder=" + inp10.placeholder + " · modelModifiers=" + JSON.stringify(inp10.modelModifiers) + " · counterText=" + inp10.counterText
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingS
                    NovaInput {
                        id: inp10
                        width: 300; height: 48
                        label: "Attributes"
                        maxLength: st.i10Idx === 1 ? 12 : 0
                        placeholder: st.i10Idx === 2 ? "请输入…" : ""
                        modelModifiers: st.i10Idx === 2 ? ["trim", "capitalize"] : []
                        counter: st.i10Idx === 1
                        Component.onCompleted: modelValue = ""
                    }
                    NovaBtn { text: "切原生属性档"; size: "sm"; onClicked: page.d10() }
                }
            }

            // 11 · Clearable —— 组件 onCleared 真清值
            DemoCard {
                id: c11
                pal: page.pal
                title: "11 · Clearable"
                note: "逐字对标 Clearable.vue。NovaField.clear() 只发 cleared()，NovaInput 组件内 onCleared 已真清值并 resetValidation；本页用 Connections 观测（不覆盖组件 handler），演练「写值 + 清空」真实把 modelValue 置空，状态行显示 cleared 计数。"
                status: "cleared=" + st.i11Cleared + " · modelValue=" + JSON.stringify(st.i11Val) + " · clearable=" + st.i11Clearable + " · 显示文本=" + inp11._text
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingS
                    NovaInput { id: inp11; width: 300; height: 48; label: "Clearable"; clearable: st.i11Clearable; Component.onCompleted: modelValue = st.i11Val; onEditingFinished: { } }
                    NovaBtn { text: "写值 + 清空"; size: "sm"; onClicked: page.d11() }
                    NovaCheckbox { label: "clearable"; modelValue: st.i11Clearable; onValueChanged: function (v) { st.i11Clearable = v } }
                }
                Connections {
                    target: inp11
                    function onModelValueChanged() { st.i11Val = inp11.modelValue }
                    function onCleared() { st.i11Cleared++ }
                }
            }

            // 12 · Input types
            DemoCard {
                id: c12
                pal: page.pal
                title: "12 · Input types"
                note: "逐字对标 InputTypeNumber/InputTypeFile 等 3 例。切 type 真实改 echoMode/输入法（text/password/number/email/tel/url/search）；如实标注 Qt Quick 无 file 类型选择器，以类型列表 + 状态镜像等效，不虚报 1:1。"
                status: "type=" + st.i12Types[st.i12Idx] + " · echoMode=" + inp12._isPassword + " · typedValue=" + JSON.stringify(inp12.typedValue) + " · _isArea=" + inp12._isArea
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingS
                    NovaInput { id: inp12; width: 300; height: 48; label: "Type: " + st.i12Types[st.i12Idx]; type: st.i12Types[st.i12Idx]; Component.onCompleted: modelValue = "nova123" }
                    NovaBtn { text: "切 type"; size: "sm"; onClicked: page.d12() }
                }
            }

            // 13 · Textarea
            DemoCard {
                id: c13
                pal: page.pal
                title: "13 · Textarea"
                note: "逐字对标 Textarea/Autogrow.vue。type=textarea 真实切到 TextArea 多行通道；autogrow 真实改 customControlH（组件按 implicitHeight 自增高），状态行显示派生控件高度。"
                status: "autogrow=" + st.i13Grow + " · _isArea=" + inp13._isArea + " · customControlH=" + inp13.customControlH + " · _controlH=" + inp13._controlH
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingS
                    NovaInput { id: inp13; width: 320; height: 110; label: "Textarea"; type: "textarea"; autogrow: st.i13Grow; Component.onCompleted: modelValue = "Nova Input\n多行文本\n第三行" }
                    NovaBtn { text: "切 autogrow"; size: "sm"; onClicked: page.d13() }
                }
            }

            // 14 · Prefix and suffix
            DemoCard {
                id: c14
                pal: page.pal
                title: "14 · Prefix and suffix"
                note: "逐字对标 PrefixSuffix.vue。切档真实改 NovaField 基类 prefix/suffix（控件区 Row 内 Text 可见），状态行显示当前前后缀。"
                status: "档=" + st.i14Idx + " · prefix=" + inp14.prefix + " · suffix=" + inp14.suffix + " · _style=" + inp14._style
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingS
                    NovaInput {
                        id: inp14
                        width: 300; height: 48
                        label: "Amount"
                        prefix: st.i14Idx === 1 ? "¥" : ""
                        suffix: st.i14Idx === 2 ? ".00" : ""
                        Component.onCompleted: modelValue = "128"
                    }
                    NovaBtn { text: "切 prefix / suffix"; size: "sm"; onClicked: page.d14() }
                }
            }

            // 15 · Custom Label
            DemoCard {
                id: c15
                pal: page.pal
                title: "15 · Custom Label"
                note: "逐字对标 CustomLabel.vue。切档真实改 label / stackLabel / labelSlot；如实标注 Qt Quick 无 #label 命名槽，本库以 labelSlot(T38 位) 等效，不虚报命名槽复刻。"
                status: "档=" + st.i15Idx + " · label=" + inp15.label + " · stackLabel=" + inp15.stackLabel + " · labelSlot=" + inp15.labelSlot + " · _floated=" + inp15._floated
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingS
                    NovaInput {
                        id: inp15
                        width: 300; height: 48
                        label: st.i15Idx === 2 ? "自定义标题" : "Label"
                        stackLabel: st.i15Idx === 1
                        labelSlot: st.i15Idx === 2
                        Component.onCompleted: modelValue = "value"
                    }
                    NovaBtn { text: "切 label 档"; size: "sm"; onClicked: page.d15() }
                }
            }

            // 16 · Shadow text
            DemoCard {
                id: c16
                pal: page.pal
                title: "16 · Shadow text"
                note: "逐字对标 ShadowText.vue。切 shadowText 并把 modelValue 置空，组件内影子文本（空值且未聚焦时显示）真实出现；状态行显示当前影子文案。"
                status: "shadow档=" + st.i16Idx + " · shadowText=" + inp16.shadowText + " · _text=" + JSON.stringify(inp16._text) + " · modelValue=" + JSON.stringify(inp16.modelValue)
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingS
                    NovaInput {
                        id: inp16
                        width: 300; height: 48
                        label: "Shadow"
                        shadowText: st.i16Idx === 1 ? "例如：hello@nova.dev" : ""
                        Component.onCompleted: modelValue = ""
                    }
                    NovaBtn { text: "切影子文本 + 清空"; size: "sm"; onClicked: page.d16() }
                }
            }

            // 17 · Slots with QBtn type submit —— Quasar 0 例
            DemoCard {
                id: c17
                pal: page.pal
                title: "17 · Slots with QBtn type “submit”"
                note: "如实标注：QInput.json 该节 examples=0；Qt Quick 无 QBtn type=submit 命名槽，本库以真实 NovaInput + 提交按钮 + 状态镜像拼装 name=value 等效，不虚报 1:1。"
                status: "submits=" + st.i17Submits + " · value=" + JSON.stringify(st.i17Val) + " · form=" + st.i17Form
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingS
                    NovaInput { id: inp17; width: 280; height: 48; label: "Slot field"; Component.onCompleted: modelValue = st.i17Val }
                    NovaBtn { text: "Submit (type=submit 等效)"; size: "sm"; onClicked: page.d17() }
                    NovaChip { text: "提交 " + st.i17Submits + " 次"; dense: true; outlined: true }
                }
                Connections {
                    target: inp17
                    function onModelValueChanged() { st.i17Val = inp17.modelValue }
                }
            }

            // 18 · Debouncing model
            DemoCard {
                id: c18
                pal: page.pal
                title: "18 · Debouncing model"
                note: "逐字对标 Debouncing.vue。切 debounce 真实改组件内 Timer.interval（0 立即 / 300 / 800ms），状态行显示当前防抖毫秒数。"
                status: "debounce=" + st.i18Debounce + " · interval=" + inp18.debounce + " · modelValue=" + JSON.stringify(inp18.modelValue)
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingS
                    NovaInput { id: inp18; width: 300; height: 48; label: "Debounce"; debounce: st.i18Debounce; Component.onCompleted: modelValue = "typing" }
                    NovaBtn { text: "切 debounce"; size: "sm"; onClicked: page.d18() }
                }
            }

            // 19 · Lazy model update —— 无 .lazy，等效
            DemoCard {
                id: c19
                pal: page.pal
                title: "19 · Lazy model update"
                note: "逐字对标 LazyModel.vue。如实标注：Qt Quick 无 .lazy 模型修饰，本库以 debounce + editingFinished 提交信号镜像等效；onEditingFinished 真实接线，演练计数并切 debounce 档。"
                status: "档=" + st.i19Idx + " · debounce=" + inp19.debounce + " · editingFinished=" + st.i19Edits + " · _text=" + JSON.stringify(inp19._text)
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingS
                    NovaInput {
                        id: inp19
                        width: 300; height: 48
                        label: "Lazy (等效)"
                        debounce: st.i19Idx === 1 ? 500 : 0
                        Component.onCompleted: modelValue = "lazy"
                        onEditingFinished: st.i19Edits++
                    }
                    NovaBtn { text: "切档 + 提交计数"; size: "sm"; onClicked: page.d19() }
                }
            }

            // 20 · Loading state
            DemoCard {
                id: c20
                pal: page.pal
                title: "20 · Loading state"
                note: "逐字对标 LoadingState.vue。loadingState 为 T38 CAPABILITY 位，经 S2 Binding 接到 NovaField 既有 loading（组件内转圈 Canvas 真实渲染），状态行显示 caps 与 loading 真值。"
                status: "loadingState=" + st.i20Loading + " · loading=" + inp20.loading + " · caps.loadingState=" + inp20.t38CapsNovaInput.loadingState
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingS
                    NovaInput { id: inp20; width: 300; height: 48; label: "Loading"; loadingState: st.i20Loading; Component.onCompleted: modelValue = "loading" }
                    NovaBtn { text: "切 loading"; size: "sm"; onClicked: page.d20() }
                }
            }

            // 21 · Multiple masks
            DemoCard {
                id: c21
                pal: page.pal
                title: "21 · Multiple masks"
                note: "逐字对标 MaskMultiple.vue。如实标注：Qt Quick 无 Quasar mask 处理器，本库以 masks(T38 位) + fillMask/reverseFillMask/unmaskedValue(T47 位) 状态镜像等效，状态行读 t47Caps 真值。"
                status: "masks=" + inp21.masks + " · fillMask=" + inp21.fillMask + " · reverseFillMask=" + inp21.reverseFillMask + " · unmaskedValue=" + inp21.unmaskedValue
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingS
                    NovaInput {
                        id: inp21
                        width: 300; height: 48
                        label: "Mask"
                        masks: st.i21Idx === 1
                        fillMask: st.i21Idx === 1
                        reverseFillMask: st.i21Idx === 0
                        unmaskedValue: st.i21Idx === 1 ? "13800000000" : ""
                        Component.onCompleted: modelValue = "(138) 0000-0000"
                    }
                    NovaBtn { text: "切 mask 位"; size: "sm"; onClicked: page.d21() }
                }
            }

            // 22 · Custom mask tokens v2.18.4+
            DemoCard {
                id: c22
                pal: page.pal
                title: "22 · Custom mask tokens v2.18.4+"
                note: "逐字对标 MaskCustomTokens.vue。如实标注：本库无自定义 mask token 解析引擎，以 maskTokens(T47 可配置位) + 状态镜像等效，状态行显示数组真值，不虚报解析能力。"
                status: "档=" + st.i22Idx + " · maskTokens=" + JSON.stringify(inp22.maskTokens) + " · caps.maskTokens=" + JSON.stringify(inp22.t47CapsNovaInput.maskTokens)
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingS
                    NovaInput { id: inp22; width: 300; height: 48; label: "Tokens"; maskTokens: st.i22Idx === 1 ? ["#", "S", "A"] : null; Component.onCompleted: modelValue = "AB-12" }
                    NovaBtn { text: "切 maskTokens"; size: "sm"; onClicked: page.d22() }
                }
            }

            // 23 · Using third party mask processors —— Quasar 0 例
            DemoCard {
                id: c23
                pal: page.pal
                title: "23 · Using third party mask processors"
                note: "如实标注：QInput.json 该节 examples=0；Qt Quick 无第三方 mask 处理器接入机制，本库以 thirdPartyMask(T38 CAPABILITY 位) 状态镜像等效，不虚报集成。"
                status: "档=" + st.i23Idx + " · thirdPartyMask=" + JSON.stringify(inp23.thirdPartyMask) + " · caps.thirdPartyMask=" + JSON.stringify(inp23.t38CapsNovaInput.thirdPartyMask)
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingS
                    NovaInput { id: inp23; width: 300; height: 48; label: "3rd party"; thirdPartyMask: st.i23Idx === 1 ? ["maskito", "imask"] : null; Component.onCompleted: modelValue = "000.000.000-00" }
                    NovaBtn { text: "切 thirdPartyMask"; size: "sm"; onClicked: page.d23() }
                }
            }

            // 24 · Internal validation
            DemoCard {
                id: c24
                pal: page.pal
                title: "24 · Internal validation"
                note: "逐字对标 ValidationAsync/ValidationForm 等 5 例。切 rules 档（required / email）并调用公开 validate()；NovaField 校验引擎真实产出 hasError/effectiveError。如实标注：Qt 侧无异步规则 Promise，以同步内置规则等效。"
                status: "档=" + st.i24Idx + " · rules=" + JSON.stringify(inp24.rules) + " · hasError=" + inp24.hasError + " · effectiveError=" + inp24.effectiveError
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingS
                    NovaInput {
                        id: inp24
                        width: 300; height: 56
                        label: "Email"
                        rules: st.i24Idx === 1 ? ["required", "email"] : []
                        Component.onCompleted: modelValue = ""
                        onValidated: function (ok) { }
                    }
                    NovaBtn { text: "切 rules + validate()"; size: "sm"; onClicked: page.d24() }
                }
            }

            // 25 · External validation
            DemoCard {
                id: c25
                pal: page.pal
                title: "25 · External validation"
                note: "逐字对标 ValidationExternal/ValidationSlots.vue。切外部 error / errorMessage 真实强置错误态（红框 + 错误文案）；如实标注 Qt Quick 无 #error 命名槽，以 errorMessage 文本等效。"
                status: "档=" + st.i25Idx + " · error=" + inp25.error + " · errorMessage=" + inp25.errorMessage + " · hasError=" + inp25.hasError + " · effectiveError=" + inp25.effectiveError
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingS
                    NovaInput {
                        id: inp25
                        width: 300; height: 56
                        label: "External"
                        error: st.i25Idx === 1
                        errorMessage: st.i25Idx === 1 ? "服务端校验未通过" : ""
                        Component.onCompleted: modelValue = "value"
                    }
                    NovaBtn { text: "切外部错误"; size: "sm"; onClicked: page.d25() }
                }
            }

            // 26 · Native form submit
            DemoCard {
                id: c26
                pal: page.pal
                title: "26 · Native form submit"
                note: "逐字对标 NativeForm.vue。如实标注：Qt Quick 无原生 FormData，本库以受控状态镜像拼装 name=value 行；Submit 真实计数并刷新结果，不虚报原生 form。"
                status: "submits=" + st.i26Submits + " · name=" + inp26.name + " · value=" + JSON.stringify(st.i26Val) + " · form=" + st.i26Form
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingS
                    NovaInput { id: inp26; width: 300; height: 48; label: "Email"; name: "email"; Component.onCompleted: modelValue = st.i26Val }
                    NovaBtn { text: "Submit"; size: "sm"; onClicked: page.d26() }
                    NovaChip { text: "提交 " + st.i26Submits + " 次"; dense: true; outlined: true }
                }
                Connections {
                    target: inp26
                    function onModelValueChanged() { st.i26Val = inp26.modelValue }
                }
                Text {
                    width: parent.width
                    wrapMode: Text.WordWrap
                    text: "formData: " + (st.i26Form !== "" ? st.i26Form : "(empty)")
                    font.pixelSize: NovaTheme.fontXS
                    color: (page.pal ? page.pal.primaryText : NovaTheme.primaryText)
                }
            }

            Item { width: 1; height: 8 }
        }
    }
}
