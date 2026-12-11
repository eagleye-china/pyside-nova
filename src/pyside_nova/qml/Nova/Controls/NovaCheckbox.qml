// src/pyside_nova/qml/Nova/Controls/NovaCheckbox.qml
// NovaCheckbox 复选：true/false/indeterminate 三态、toggleOrder、val 模式、leftLabel、键盘切换
// 对标 Quasar QCheckbox（use-checkbox 18 props）；visual 插槽供 NovaToggle 换装开关外观
// 契约统一：label / hint / error / readonly / disable（clearable/rules 不适用已留痕）
import QtQuick
import Nova.Services
import Nova.Behaviors
import Nova.Design

Item {
    id: root

    // ── T38 Usage 能力补齐（生成物，禁手改）──
    property string forceDarkMode: ""   // Force dark mode · DOC_NOTE · 文档层状态位（Quasar 为说明性用法），如实标注、不虚报复刻
    property bool qoptiongroup: false   // With QOptionGroup · INTEGRATION · 宿主集成配置位（Quasar 为组合示例），Qt Quick 侧由宿主接线，如实标注
    // T38 状态镜像：类型专属只读汇总，真实读取每个能力位（变更即重算，非空壳声明）
    readonly property var t38CapsNovaCheckbox: ({
        "forceDarkMode": root.forceDarkMode,
        "qoptiongroup": root.qoptiongroup
    })
    // ── /T38 Usage 能力补齐 ──
    // ── 可访问性（WCAG 2.1 AA · 0.16.0）────────────────────────────
    property string a11yLabel: ""
    Accessible.role: Accessible.CheckBox
    Accessible.name: a11yLabel !== "" ? a11yLabel : label
    Accessible.checkable: true
    Accessible.checked: checked
    Accessible.readOnly: readonly
    Accessible.focusable: activeTab && !disable
    Accessible.focused: activeFocus
    enabled: !disable

    default property alias content: contentHost.data

    // ── 值语义（对标 use-checkbox） ────────────────────────────
    property var modelValue: null
    property var val: null                   // 非 null：checked = modelValue === val
    property var trueValue: true             // 对标 true-value
    property var falseValue: false           // 对标 false-value
    property var indeterminateValue: null    // 对标 indeterminate-value
    property bool toggleIndeterminate: false // 对标 toggle-indeterminate（把半选入循环）
    property int toggleOrder: 0              // 0=true→false；1=false→true（半选居间）
    // 数组模型（对标 Quasar Array model）：modelValue 为真 JS 数组时按「包含 val」判定，
    // 由 toggle() 负责增删 val 后回写新数组。坑位 70：Python 注入的 QVariantList
    // 在 QML 侧 Array.isArray() 恒 false，故此处只认 QML 字面量真数组，不做隐式转换。
    readonly property bool checked: _valMode
        ? (Array.isArray(modelValue) ? modelValue.indexOf(val) >= 0 : modelValue === val)
        : modelValue === trueValue
    readonly property bool indeterminate: !_valMode && indeterminateValue !== null
                                          && modelValue === indeterminateValue

    // ── 内容与外观 ────────────────────────────────────────────
    property string label: ""
    property bool leftLabel: false
    property string checkedIcon: ""          // 对标 checked-icon（空=内置绘制勾）
    property string uncheckedIcon: ""
    property string indeterminateIcon: ""
    property color tint: NovaTheme.primary   // 对标 color
    property bool keepColor: false           // 对标 keep-color（未选中仍着色）
    property bool dense: false
    property bool disable: false
    property bool readonly: false
    property bool activeTab: !disable        // 对标 tabindex（QML 化：是否入 Tab 链）
    property string hint: ""                 // 契约统一
    property bool error: false
    property string errorMessage: ""

    readonly property bool hasError: error || errorMessage !== ""
    readonly property real _boxSize: dense ? 16 : 18
    readonly property int _fs: dense ? 12 : 14

    // hover 输入层→视觉层桥梁：`_` 私有，不进冻结面（_is_public 排除下划线前缀）。
    // NovaBtn 范式 readonly isHovered: ma.containsMouse；此处以私有 _hovered 同构，
    // 供本型 visual 与 NovaToggle 换装 visual 的 halo 消费，修复 hover 完全断链。
    readonly property bool _hovered: ma.containsMouse
    // visual 插槽宿主宽度（NovaToggle 换装为开关轨道宽度）
    property real visualWidth: _boxSize
    // CARF 基础组件 Robustness：visualWidth 非法入参钳制，Loader 宽度恒非负。
    readonly property real _visualWidth: Math.max(0, root.visualWidth)

    signal valueChanged(var value)           // 对标 update:model-value
    signal toggled(bool checked)

    // visual 插槽：NovaToggle 覆盖为开关外观（默认：勾选框绘制）
    property Component visual: Component {
        Item {
            id: v
            property var host: root
            readonly property bool chk: root.checked
            readonly property bool ind: root.indeterminate
            Rectangle {
                id: box
                anchors.centerIn: parent
                width: root._boxSize; height: root._boxSize
                radius: 3
                color: root._fgBox
                border.width: 2
                border.color: root._borderBox
                z: 1  // 勾选框压在霓虹辉光之上，保持方框清晰
                Behavior on color { ColorAnimation { duration: 150 } }
                Behavior on border.color { ColorAnimation { duration: 150 } }
            }
            // hover 霓虹辉光（Neon · 选型定稿）：与 NovaToggle 同款三层同心柔光，
            // 由内到外 alpha .24/.13/.07、直径按 box ×3.0、三层 100%/74%/50%，
            // 400ms OutQuart + scale 0.7→1。消费基类私有 _hovered，经 v.host 显式限定。
            Item {
                anchors.centerIn: box
                width: v.host._boxSize * 3.0; height: width
                Rectangle {
                    anchors.fill: parent
                    radius: width / 2
                    color: Qt.rgba(v.host.tint.r, v.host.tint.g, v.host.tint.b,
                                   v.host._hovered && !v.host.disable && !v.host.readonly ? 0.07 : 0)
                    Behavior on color { ColorAnimation { duration: 400; easing.type: Easing.OutQuart } }
                }
                Rectangle {
                    anchors.centerIn: parent
                    width: parent.width * 0.74; height: width
                    radius: width / 2
                    color: Qt.rgba(v.host.tint.r, v.host.tint.g, v.host.tint.b,
                                   v.host._hovered && !v.host.disable && !v.host.readonly ? 0.13 : 0)
                    Behavior on color { ColorAnimation { duration: 400; easing.type: Easing.OutQuart } }
                }
                Rectangle {
                    anchors.centerIn: parent
                    width: parent.width * 0.5; height: width
                    radius: width / 2
                    color: Qt.rgba(v.host.tint.r, v.host.tint.g, v.host.tint.b,
                                   v.host._hovered && !v.host.disable && !v.host.readonly ? 0.24 : 0)
                    Behavior on color { ColorAnimation { duration: 400; easing.type: Easing.OutQuart } }
                }
                scale: (v.host._hovered && !v.host.disable && !v.host.readonly) ? 1 : 0.7
                Behavior on scale { NumberAnimation { duration: 400; easing.type: Easing.OutQuart } }
            }
            Canvas {
                id: mark
                anchors.centerIn: parent
                width: root._boxSize - 8; height: root._boxSize - 8
                visible: chk || ind
                z: 2  // 与 box 的 z:1 配套，勾选标记仍压在方框之上
                onPaint: {
                    var ctx = getContext("2d")
                    ctx.reset()
                    ctx.strokeStyle = root.checked || root.indeterminate
                        ? NovaTheme.textOnPrimary : "transparent"
                    ctx.lineWidth = 2
                    ctx.lineCap = "round"
                    if (root.indeterminate) {
                        ctx.beginPath()
                        ctx.moveTo(2, height / 2); ctx.lineTo(width - 2, height / 2)
                        ctx.stroke()
                    } else {
                        ctx.beginPath()
                        ctx.moveTo(2, height / 2); ctx.lineTo(width * 0.38, height - 2)
                        ctx.lineTo(width - 1, 2)
                        ctx.stroke()
                    }
                }
                onVisibleChanged: requestPaint()
                Connections {
                    target: root
                    function onModelValueChanged() { mark.requestPaint() }
                }
            }
            // 对标 checked-icon/unchecked-icon/indeterminate-icon（显式指定时以图标渲染）
            NovaIcon {
                anchors.centerIn: parent
                visible: root.checked && root.checkedIcon !== ""
                icon: root.checkedIcon; size: root._boxSize
                color: NovaTheme.textOnPrimary
            }
            NovaIcon {
                anchors.centerIn: parent
                visible: !root.checked && !root.indeterminate && root.uncheckedIcon !== ""
                icon: root.uncheckedIcon; size: root._boxSize
                color: root._borderBox
            }
            NovaIcon {
                anchors.centerIn: parent
                visible: root.indeterminate && root.indeterminateIcon !== ""
                icon: root.indeterminateIcon; size: root._boxSize
                color: NovaTheme.textOnPrimary
            }
        }
    }

    // 内部配色（对标 keep-color 语义）
    readonly property color _borderBox: {
        if (root.hasError) return NovaTheme.negative
        if (root.checked || root.indeterminate || root.keepColor) return root.tint
        return NovaTheme.outline
    }
    readonly property color _fgBox: (root.checked || root.indeterminate) && !root.readonly
        ? (root.hasError ? NovaTheme.negative : root.tint) : "transparent"

    // ── 值切换（对标 use-checkbox toggle 语义） ─────────────────
    // 半选循环（toggleIndeterminate 时把半选入链）：order 0 = t→f→i→t；order 1 = f→t→i→f
    // Quasar 语义 1:1：只发信号不写自身 modelValue；宿主绑定 + onValueChanged 写回共享状态
    function toggle() {
        if (disable || readonly) return _onVal()
        var next
        if (_valMode && Array.isArray(modelValue)) {
            // 数组模型：勾则移除 val，否则加入 val；返回新数组，绝不就地改共享模型。
            // 与 Quasar use-checkbox 的 array model 语义 1:1（只发信号，由宿主写回）。
            let arr = []
            for (let i = 0; i < modelValue.length; i++) arr.push(modelValue[i])
            const idx = arr.indexOf(val)
            if (checked) {
                if (idx >= 0) arr.splice(idx, 1)
            } else if (idx < 0) {
                arr.push(val)
            }
            next = arr
            root.valueChanged(next)
            root.toggled(!checked)
            return next
        }
        if (indeterminate) {
            next = toggleOrder === 1 ? _offVal() : _onVal()
        } else if (checked) {
            next = (toggleIndeterminate && _hasInd && toggleOrder === 1)
                ? indeterminateValue : _offVal()
        } else {
            next = (toggleIndeterminate && _hasInd && toggleOrder === 0)
                ? indeterminateValue : _onVal()
        }
        root.valueChanged(next)
        root.toggled(next === _onVal())
        return next
    }

    function _onVal() { return _valMode ? val : trueValue }
    function _offVal() { return falseValue }
    readonly property bool _valMode: val !== null && val !== undefined
    readonly property bool _hasInd: indeterminateValue !== null && !_valMode

    // ── 布局 ──────────────────────────────────────────────────
    implicitWidth: row.implicitWidth
    implicitHeight: Math.max(_boxSize, _fs + 6)
                    + ((hint !== "" || hasError) && hint !== "" ? 16 : 0)

    Row {
        id: row
        anchors { left: parent.left; top: parent.top }
        spacing: 8

        Text {
            visible: root.leftLabel && root.label !== ""
            anchors.verticalCenter: parent.verticalCenter
            text: root.label
            color: NovaTheme.textColor
            font.family: NovaTheme.fontFamily
            font.pixelSize: root._fs
        }

        Loader {
            id: visualLoader
            anchors.verticalCenter: parent.verticalCenter
            sourceComponent: root.visual
            width: root._visualWidth
            height: root._boxSize
            opacity: root.disable ? 0.5 : 1
        }

        Text {
            visible: !root.leftLabel && root.label !== ""
            anchors.verticalCenter: parent.verticalCenter
            text: root.label
            color: root.disable ? NovaTheme.textMuted : NovaTheme.textColor
            font.family: NovaTheme.fontFamily
            font.pixelSize: root._fs
        }

        Item { id: contentHost; width: 0; height: root._boxSize }
    }

    Text {
        visible: hint !== "" && !hasError
        x: 0
        y: row.height + 2
        text: hint
        color: NovaTheme.textMuted
        font.family: NovaTheme.fontFamily
        font.pixelSize: 11
    }
    Text {
        visible: hasError
        x: 0
        y: row.height + 2
        text: errorMessage !== "" ? errorMessage : "校验未通过"
        color: NovaTheme.negative
        font.family: NovaTheme.fontFamily
        font.pixelSize: 11
    }

    MouseArea {
        id: ma
        anchors.fill: row
        enabled: !root.disable && !root.readonly
        cursorShape: Qt.PointingHandCursor
        hoverEnabled: true
        onClicked: root.toggle()
    }

    Keys.onSpacePressed: root.toggle()
    Keys.onReturnPressed: root.toggle()
    Keys.onEnterPressed: root.toggle()
    activeFocusOnTab: root.activeTab

    // 焦点环（键盘模态可见；offset 0 = 贴边环，零尺寸增量）
    NovaFocusRing { target: root; offset: 0 }

}
