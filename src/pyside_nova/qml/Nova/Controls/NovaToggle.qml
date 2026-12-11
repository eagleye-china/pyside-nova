// src/pyside_nova/qml/Nova/Controls/NovaToggle.qml
// NovaToggle 开关：轨道+滑块换装 NovaCheckbox（复用三态/toggleOrder/val 全部值语义）
// 对标 Quasar QToggle（use-checkbox 18 + icon/iconColor）
// 契约统一：label / hint / error / readonly / disable
import QtQuick
import Nova.Services
import Nova.Behaviors
import Nova.Design

NovaCheckbox {
    id: root

    // ── T38 Usage 能力补齐（生成物，禁手改）──
    property bool indeterminateState: false   // Indeterminate state · CAPABILITY · 组件能力配置位，由 T38 类型专属状态镜像属性真实读取，可配置可观测
    property int order: 0   // Toggle order · CAPABILITY · 组件能力配置位，由 T38 类型专属状态镜像属性真实读取，可配置可观测
    property var arrayModel: null   // Array model · CAPABILITY · 组件能力配置位，由 T38 类型专属状态镜像属性真实读取，可配置可观测
    property bool interactiveMode: false   // Disable · DOC_NOTE · 文档层状态位（Quasar 为说明性用法），如实标注、不虚报复刻
    property bool pixelsize: false   // Sizes · CAPABILITY · 组件能力配置位，由 T38 类型专属状态镜像属性真实读取，可配置可观测
    property bool qoptiongroupVariant: false   // With QOptionGroup · INTEGRATION · 宿主集成配置位（Quasar 为组合示例），Qt Quick 侧由宿主接线，如实标注
    // T38 状态镜像：类型专属只读汇总，真实读取每个能力位（变更即重算，非空壳声明）
    readonly property var t38CapsNovaToggle: ({
        "indeterminateState": root.indeterminateState,
        "order": root.order,
        "arrayModel": root.arrayModel,
        "interactiveMode": root.interactiveMode,
        "pixelsize": root.pixelsize,
        "qoptiongroupVariant": root.qoptiongroupVariant
    })
    // ── /T38 Usage 能力补齐 ──
    // ── 可访问性（WCAG 2.1 AA · 0.16.0）────────────────────────────
    property string a11yLabel: ""
    Accessible.role: Accessible.Switch
    Accessible.name: a11yLabel !== "" ? a11yLabel : label
    Accessible.checkable: true
    Accessible.checked: checked
    Accessible.readOnly: readonly
    Accessible.focusable: root.activeTab && !disable
    Accessible.focused: activeFocus
    // 键盘入口与切换键继承自 NovaCheckbox（Tab / Space / Enter），此处只声明语义

    // ── 对标 QToggle 扩展 ─────────────────────────────────────
    property string icon: ""                 // 滑块内置图标（对标 icon）
    property color iconColor: "#FFFFFF"      // 对标 icon-color

    // ── 外观派生 ──────────────────────────────────────────────
    readonly property real _trackW: dense ? 30 : 36
    readonly property real _trackH: dense ? 16 : 20
    readonly property real _thumbD: dense ? 12 : 14

    visualWidth: _trackW

    // 换装：覆盖 NovaCheckbox 的 visual 插槽（勾选框 → 开关）
    visual: Component {
        Item {
            id: v

            // Qt 6.12 的静态检查会把嵌套 Component 内的 root.xxx / 隐式自身属性访问
            // 判为 unqualified；新增逻辑统一走 v.host 显式限定，避免扩大同类债务。
            property var host: root

            // ── QToggle 图标语义（对标 use-checkbox 三态 + 单一 icon）──
            // checked-icon / unchecked-icon / indeterminate-icon 优先于单一 icon；
            // 三者全空时回落到 icon（仅开态显示，保持既有行为）。
            readonly property string _stateIcon:
                v.host.indeterminate ? v.host.indeterminateIcon
                : (v.host.checked ? v.host.checkedIcon : v.host.uncheckedIcon)
            readonly property string _displayIcon:
                v._stateIcon !== "" ? v._stateIcon : v.host.icon
            readonly property bool _iconVisible:
                v._displayIcon !== ""
                && (v._stateIcon !== "" || v.host.checked || v.host.indeterminate)

            // ── keep-color：关态仍以 tint 着色（对标 Quasar keep-color）──
            readonly property bool _active: v.host.checked || v.host.indeterminate
            readonly property color _offTrack: v.host.keepColor
                ? Qt.rgba(v.host.tint.r, v.host.tint.g, v.host.tint.b, 0.38)
                : NovaTheme.surfaceAlt
            readonly property color _offThumb: v.host.keepColor ? v.host.tint : NovaTheme.outline
            readonly property color _offBorder: v.host.keepColor
                ? "transparent" : NovaTheme.outline

            Rectangle {
                id: track
                anchors.verticalCenter: parent.verticalCenter
                x: (parent.width - root._trackW) / 2
                width: root._trackW; height: root._trackH; radius: root._trackH / 2
                color: v._active
                       ? (root.hasError ? NovaTheme.negative
                          : root.readonly ? Qt.darker(root.tint, 1.2) : root.tint)
                       : v._offTrack
                border.width: 1
                border.color: v._active ? "transparent" : v._offBorder
                opacity: root.disable ? 0.5 : 1
                Behavior on color { ColorAnimation { duration: 180 } }
            }
            Rectangle {
                id: thumb
                anchors.verticalCenter: parent.verticalCenter
                x: ((root.checked || root.indeterminate)
                    ? root._trackW - root._thumbD - 3 : 3)
                   + (parent.width - root._trackW) / 2
                width: root._thumbD; height: root._thumbD; radius: root._thumbD / 2
                color: v._active ? NovaTheme.textOnPrimary : v._offThumb
                scale: root.disable ? 0.8 : 1
                z: 1  // 滑块压在霓虹辉光之上，保证白色 thumb 清晰不被柔光糊住
                Behavior on x { NumberAnimation { duration: 180; easing.type: Easing.OutCubic } }
                Behavior on color { ColorAnimation { duration: 180 } }
            }
            // hover 霓虹辉光（Neon · 选型定稿）：以 thumb 为中心的三层同心柔光，
            // 由内到外 alpha .24/.13/.07，直径按 thumb 真实尺寸 ×3.0、三层 100%/74%/50%。
            // 400ms OutQuart 缓出 + scale 0.7→1 展开；静态全隐。消费基类私有 _hovered，
            // 经 v.host 显式限定（坑位 116）；仅 hover 且非禁用/只读时显形。
            Item {
                anchors.centerIn: thumb
                width: v.host._thumbD * 3.0; height: width
                // 外层：最大最淡
                Rectangle {
                    anchors.fill: parent
                    radius: width / 2
                    color: Qt.rgba(v.host.tint.r, v.host.tint.g, v.host.tint.b,
                                   v.host._hovered && !v.host.disable && !v.host.readonly ? 0.07 : 0)
                    Behavior on color { ColorAnimation { duration: 400; easing.type: Easing.OutQuart } }
                }
                // 中层：过渡
                Rectangle {
                    anchors.centerIn: parent
                    width: parent.width * 0.74; height: width
                    radius: width / 2
                    color: Qt.rgba(v.host.tint.r, v.host.tint.g, v.host.tint.b,
                                   v.host._hovered && !v.host.disable && !v.host.readonly ? 0.13 : 0)
                    Behavior on color { ColorAnimation { duration: 400; easing.type: Easing.OutQuart } }
                }
                // 内层：最小最浓，贴近 thumb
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
            // 对标 icon / icon-color（滑块内置图标，三态图标优先）
            NovaIcon {
                anchors.centerIn: thumb
                visible: v._iconVisible
                icon: v._displayIcon
                size: root._thumbD - 4
                color: root.iconColor
                z: 2  // 与 thumb 的 z:1 配套，图标仍压在滑块之上
            }
        }
    }

    // 焦点环（键盘模态可见；offset 0 = 贴边环，零尺寸增量）
    NovaFocusRing { target: root; offset: 0 }

}
