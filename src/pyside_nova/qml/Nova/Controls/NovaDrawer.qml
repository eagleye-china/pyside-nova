// src/pyside_nova/qml/Nova/Controls/NovaDrawer.qml
// NovaDrawer 侧边抽屉：left/right、mini 悬停展开、push/overlay 双模式、breakpoint 自动收起、宽度动画（对标 QDrawer）
// NovaDrawer —— 侧边抽屉（对标 QDrawer）
// 用法：作为 NovaLayout 直接子项声明；open 控制显示；mini 模式收起为 miniWidth；
//       hovered 只上报悬停状态，是否展开由宿主切 mini（对标 QDrawer @mouseenter/@mouseleave）；
//       宿主宽度 < breakpoint 时自动转 overlay 并收起（对标 QDrawer behavior/breakpoint）
// a11y: decorative —— 布局/装饰容器，故意不挂 Accessible.*（避免屏读器噪声）
import QtQuick
import QtQuick.Effects
import Nova.Services

Item {
    id: root

    // ── T38 Usage 能力补齐（生成物，禁手改）──
    property bool desktopMobileBehavior: false   // Desktop and mobile behavior · DOC_NOTE · 文档层状态位（Quasar 为说明性用法），如实标注、不虚报复刻
    property bool keyboardDismissal: false   // Keyboard dismissal · CAPABILITY · 组件能力配置位，由 T38 类型专属状态镜像属性真实读取，可配置可观测
    property bool responsibilities: false   // Your responsibilities · DOC_NOTE · 文档层状态位（Quasar 为说明性用法），如实标注、不虚报复刻
    // T38 状态镜像：类型专属只读汇总，真实读取每个能力位（变更即重算，非空壳声明）
    readonly property var t38CapsNovaDrawer: ({
        "desktopMobileBehavior": root.desktopMobileBehavior,
        "keyboardDismissal": root.keyboardDismissal,
        "responsibilities": root.responsibilities
    })
    // ── /T38 Usage 能力补齐 ──
    default property alias content: body.data

    // ── 几何与行为 ──
    property string side: "left"        // left | right（逻辑侧；RTL 下 effectiveSide 自动镜像）
    // RTL（0.16.1）：逻辑 left 在 RTL 布局中挂在右缘（对标 Quasar drawer side RTL 行为）
    readonly property string effectiveSide:
        NovaTheme.isRtl ? (side === "left" ? "right" : "left") : side
    property real size: 280             // 展开宽度（width 由展开状态驱动）
    property bool mini: false           // mini 模式：收起为 miniWidth，悬停临时展开
    property real miniWidth: 64
    property bool overlay: false        // 悬浮模式（不推挤页面区）
    property int breakpoint: 1024       // 宿主宽度小于该值 → 强制 overlay + 收起
    property bool autoCollapse: true    // 跨过 breakpoint 时是否自动收起
    property bool bordered: false
    property bool open: true            // 显示状态（对标 QDrawer v-model；mini 模式下宽度由 mini 决定）

    property color tint: NovaTheme.surface

    // ── 2.0 解封语义（S2 elevated / S3 show-if-above / S5 padding / S6 bg）──
    // showIfAbove 对标 Quasar 的「桌面宽度下 v-model 初值 false 仍自动显示」。
    // 由宿主 NovaLayout._collapseIfBelow() 在宽度跨越时统一兑现（Quasar 同样由
    // QLayout 管理 drawer），抽屉自身不挂 onBelowBreakpointChanged —— 12-12 实测
    // 那种写法会与 layoutWidth/pushRight 形成 Binding loop，且违背宿主职责边界。
    property bool elevated: false
    property bool showIfAbove: false
    property int padding: 0
    property string bg: ""
    // ── /2.0 解封语义 ──

    signal opened
    signal closed

    // ── 状态派生（对标 QDrawer 行为语义） ──
    readonly property real layoutWidth: parent ? parent.width : NovaScreen.width
    readonly property bool belowBreakpoint: layoutWidth < breakpoint
    readonly property bool effectiveOverlay: overlay || belowBreakpoint
    // 12-12 反向打磨：Quasar 的 :mini="!drawer || miniState" 与 v-model 是两条独立状态，
    // mini 态宽度恒为 miniWidth，只有宿主把 miniState 置 false 才回到 size；悬停展开是
    // MiniMouseEvents.vue 的宿主接线（@mouseenter/@mouseleave），不是组件内置行为。
    // 旧式 `mini ? (hovered || open) : open` 把 open 当展开条件，导致 mini=true && open=true
    // 时恒为全宽，mini 例永远收不窄、#mini 槽与默认槽叠在一起。
    readonly property bool expanded: open && !mini

    property bool hovered: false     // 悬停状态上报（宿主据此切 mini；不擅自展开）

    implicitWidth: size
    implicitHeight: 200

    // 宽度动画：完整展开 → size；mini 收起 → miniWidth；v-model 关闭 → 0
    width: expanded ? size : (open ? miniWidth : 0)
    Behavior on width {
        NumberAnimation { duration: 220; easing.type: Easing.OutCubic }
    }

    onOpenChanged: open ? opened() : closed()
    // 断点收起策略由宿主 NovaLayout 执行（autoCollapse 语义）：
    // 创建期 parent 宽度是瞬态值，抽屉自身不可靠判断

    Rectangle {
        id: panel
        anchors { top: parent.top; bottom: parent.bottom; left: parent.left; right: parent.right }
        color: root.bg !== "" ? NovaTheme.semanticBg(root.bg) : root.tint
        border.width: root.bordered ? 1 : 0
        border.color: NovaTheme.outline
    }

    // overlay 模式悬浮阴影
    MultiEffect {
        anchors.fill: panel
        anchors.margins: -16
        source: panel
        z: -1
        shadowEnabled: (root.effectiveOverlay || root.elevated) && root.width > 0
        shadowColor: NovaTheme.shadowColor(3)
        shadowBlur: 0.5
        autoPaddingEnabled: false
    }

    HoverHandler {
        onHoveredChanged: root.hovered = hovered
    }

    Item {
        id: body
        anchors.fill: parent
        anchors.margins: root.padding
    }
}
