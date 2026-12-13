// examples/_kit/DrawerRecipe.qml
// B 路「消费侧配方层」单页试点（12-12 · drawer_demo）：把 Quasar QDrawer Usage 的
//   containerized QLayout 场景封装为一份可参数化复用的「配方」。
// 消费侧只需一行 DrawerRecipe { variant: "basic"; pal: ...; leftOpen: ... }
//   即得到完整 QLayout（header/toolbar + 左/右 drawer + page），对标 Quasar 一行 <q-drawer>。
// Dogfooding：容器内业务 UI 100% 由 Nova 自有组件搭成——NovaLayout / NovaHeader /
//   NovaToolbar / NovaToolbarTitle / NovaBtn / NovaIcon / NovaDrawer / NovaScrollArea /
//   NovaList / NovaItem / NovaSeparator / NovaPage / NovaText / NovaImg / NovaAvatar；
//   唯一裸 Rectangle 是 containerized 布局边框（对标 QLayout container 的 rounded-borders），
//   不裸写 Rectangle/Text 拼业务控件。
// 片段库用 QML inline component 定义（MenuRow / FiftyRows / Lorem / HeaderPicture /
//   MiniIcons / ScrollMenu），由 Loader + variant 数据驱动按需装配；Qt 6 inline component
//   定义体作用域隔离，一律以自身 property 传参、实例化处接线（不引用文件根 root）。
//   9 个官方 example 由 variant 数据驱动切换，不在消费侧堆 QML。
// 12-12 二次打磨：mini 语义对齐 Quasar `:mini="!drawer || miniState"` 与 v-model 双状态，
//   配方以 miniState 参数承接宿主职责；#mini 槽（四色图标）只在收起态显示、默认菜单只在
//   展开态显示；mini 态菜单只留图标（对标 q-drawer--mini 隐藏 label 的 CSS 语义）。
// 12-12 三次打磨（伙伴截图「红框高出、背景色不一样、是不是在拼凑」）：按官方 9 个 .vue 的
//   语义 class 上色（bg-secondary / bg-black / bg-primary text-white / bg-grey-9 / bg-grey-3 /
//   bg-cyan-8 / $dark 页面），不再拿主题结构色 surface/surfaceAlt 顶替；右抽屉按 show-if-above
//   默认显示；补完整官方 Lorem 段落使文字折行；Header 的 elevated 投影与 header 覆盖 drawer
//   的 z-order 上收到 NovaHeader / NovaLayout 组件层内部渲染，消费侧不裸拼装饰。
// 12-12 21:2x 2.0 配方回收：S1–S6 语义进入公开面后，配方不再自建 _qs* 色板 /
//   containerizedQlayout / pageColor / tint / 手工宽高绑定，改为 view / bg /
//   elevated / showIfAbove / fit 声明式接线；颜色值由 NovaTheme.semanticBg /
//   semanticText 统一解析，9 例像素与 stateLine 契约保持不变（零风险消费侧）。
// 零 API 风险：本文件位于 examples/_kit（消费侧），不进 src/、不进 qmldir、不进冻结面。
// qmllint disable unqualified missing-property
import QtQuick
import Nova.Services
import Nova.Controls

Rectangle {
    id: root

    // ── 消费侧配方参数（一行声明 = 一个完整 Usage 场景）──
    property var pal: null
    property string variant: "basic"     // basic | header-picture | menu | seamless | mini-click | mini-mouse | mini-slot | mini-to-overlay | overlay
    property bool leftOpen: true
    // 对标 Quasar v-model="drawerRight"；show-if-above 语义由 NovaDrawer.showIfAbove 承担。
    property bool rightOpen: true
    property bool miniState: true        // 对标 Quasar miniState（与 v-model 独立的第二条状态）
    property real drawerSize: 200
    property int breakpoint: 300         // 容器仅约 500px 宽，按 Quasar 700/500 等比缩放避免误入 mobile
    property string headerTitle: "Header"
    property bool bordered: true
    property bool desktopMobileBehavior: false
    property bool keyboardDismissal: false
    property bool responsibilities: false

    // ── 变体派生（数据驱动，消费侧零 QML 逻辑）──
    readonly property bool _dual: root.variant === "basic"
    readonly property bool _fifty: root.variant === "basic"
    readonly property bool _picture: root.variant === "header-picture"
    readonly property bool _menu: root.variant === "menu" || root.variant === "seamless"
        || root.variant === "overlay" || root.variant.indexOf("mini") === 0
    readonly property bool _mini: root.variant.indexOf("mini") === 0
    readonly property bool _miniSlot: root.variant === "mini-slot"
    readonly property bool _miniMouse: root.variant === "mini-mouse"
    readonly property bool _miniOverlay: root.variant === "mini-to-overlay"
    readonly property bool _toOverlay: root.variant === "overlay" || root._miniOverlay
    readonly property bool _miniByClick: root.variant === "mini-click"
    // Desktop and mobile behavior：desktop 占布局空间，mobile 不占 + 悬浮。
    // 抬 breakpoint 触发 NovaDrawer.belowBreakpoint → effectiveOverlay 的真实切换。
    readonly property int _effBreakpoint: root.desktopMobileBehavior
        ? Math.max(120, root.breakpoint + 400) : root.breakpoint

    // ── mini 收起态判定（直接读内部 NovaDrawer 的真实几何状态）──
    // Quasar `#mini` 命名槽只在 q-drawer--mini 时渲染；收起态与默认槽严格互斥，
    // 否则四色图标会叠在菜单文字上（12-12 截图实测缺陷）。
    readonly property bool _miniCollapsed: leftDrawer.mini && leftDrawer.open && !leftDrawer.expanded

    // ── 菜单数据（消费侧配方参数，inline component 只接 property，不引用文件根）──
    // Menu.vue：7 项导航菜单，Outbox active，Inbox/Spam 后有 separator
    readonly property var _navRows: [
        { label: "Inbox", icon: "material:inbox", active: false, sep: true },
        { label: "Outbox", icon: "material:send", active: true, sep: false },
        { label: "Trash", icon: "material:delete", active: false, sep: false },
        { label: "Spam", icon: "material:error", active: false, sep: true },
        { label: "Settings", icon: "material:settings", active: false, sep: false },
        { label: "Send Feedback", icon: "material:feedback", active: false, sep: false },
        { label: "Help", icon: "material:help", active: false, sep: false }
    ]
    // Mini* 4 例共用 Inbox/Star/Send/Drafts（Star active，Send 后有 separator）
    readonly property var _miniRows: [
        { label: "Inbox", icon: "material:inbox", active: false, sep: false },
        { label: "Star", icon: "material:star", active: true, sep: false },
        { label: "Send", icon: "material:send", active: false, sep: true },
        { label: "Drafts", icon: "material:drafts", active: false, sep: false }
    ]

    // ── 真实状态读回（snapshot 取此串；逐项读自内部 NovaDrawer，非空壳声明）──
    readonly property string stateLine:
        root.variant + "|L" + (leftDrawer.open ? 1 : 0)
        + "|R" + (rightDrawer.open ? 1 : 0)
        + "|mini" + (leftDrawer.mini ? 1 : 0)
        + "|ov" + (leftDrawer.effectiveOverlay ? 1 : 0)
        + "|exp" + (leftDrawer.expanded ? 1 : 0)
        + "|bp" + leftDrawer.breakpoint
        + "|bd" + (leftDrawer.bordered ? 1 : 0)

    signal toggled()

    // ── 主题回落（宿主注入 pal 优先，独立跑时回落 NovaTheme）──
    readonly property color _page: root.pal ? root.pal.page : NovaTheme.page
    readonly property color _surface: root.pal ? root.pal.surface : NovaTheme.surface
    readonly property color _surfaceAlt: root.pal ? root.pal.surfaceAlt : NovaTheme.surfaceAlt
    readonly property color _outline: root.pal ? root.pal.outline : NovaTheme.outline
    readonly property color _primary: root.pal ? root.pal.primary : NovaTheme.primary

    // ── Quasar Usage 语义色板（12-12 三次打磨，按官方 .vue 的 class 逐项对齐）──
    // Basic.vue / Menu.vue / Mini*.vue / OverlayMode.vue 等 8 例：
    //   q-header elevated :class="$q.dark.isActive ? 'bg-secondary' : 'bg-black'"
    //   q-drawer :class="$q.dark.isActive ? 'bg-grey-9' : 'bg-grey-3'"
    //   Basic.vue 左抽屉例外：class="bg-primary text-white"
    //   HeaderPicture.vue：q-header class="bg-cyan-8"；MenuSeamless.vue：bg-primary
    //   页面为 Quasar dark 主体 $dark #1D1D1D + 白字；light 下白页面 + 深字。
    // 旧配方一律用 pal 的 page/surface/surfaceAlt/primary 结构色，语义色板缺位，
    // 于是出现「Header 蓝紫、左抽屉灰、右抽屉不显示」的观感差异。
    // 2.0 配方回收：颜色值全部上收到 NovaTheme.semanticBg / semanticText（S6），
    // 配方只声明 Quasar 语义名，不再自建 _qs* 色板。_dark 只是明暗判定、
    // _border 只是 container 装饰边框（非 Quasar class 体系），如实保留。
    readonly property bool _dark: !(root.pal && root.pal.mode === "light")
    readonly property string _pageBg: root._dark ? "dark-page" : "bg-white"
    readonly property string _pageText: root._dark ? "text-white" : "text-dark"
    readonly property string _headerBg: root.variant === "header-picture" ? "bg-cyan-8"
        : (root.variant === "seamless" && root._dark) ? "bg-primary"
        : (root._dark ? "bg-secondary" : "bg-black")
    readonly property string _leftBg: root._dual ? "bg-primary"
        : (root._dark ? "bg-grey-9" : "bg-grey-3")
    readonly property string _rightBg: root._dark ? "bg-grey-9" : "bg-grey-3"
    readonly property string _leftText: root._dual ? "text-white" : root._pageText
    readonly property color _border: root._dark ? "#3A3A3A" : root._outline

    // 完整官方段落（Basic.vue 的 15 段 <p> 文案，逐字留档），短句会被单行吞掉、
    // 折不出 Quasar 的多行段落效果。
    readonly property string _lorem: "Lorem ipsum dolor sit amet consectetur adipisicing elit. "
        + "Fugit nihil praesentium molestias a adipisci, dolore vitae odit, quidem "
        + "consequatur optio voluptates asperiores pariatur eos numquam rerum "
        + "delectus commodi perferendis voluptate?"

    width: parent ? parent.width : 560
    height: 300                                  // Quasar container QLayout · style="height: 300px"
    // 12-12：DemoCard.bodyCol 是 Column，按子项 implicitHeight 累加卡片高度；
    // 只给 height 不给 implicitHeight 会让卡片高度算成 0、Flickable 滚不到后续示例。
    implicitWidth: 560
    implicitHeight: 300
    radius: NovaTheme.radiusM
    color: NovaTheme.semanticBg(root._pageBg)
    border.width: 1
    border.color: root._border
    clip: true

    // ── 片段库（inline component · 对标 Quasar 每个 .vue SFC 的可复用模板）──

    // 导航菜单行：NovaItem 便捷 icon/label + 可选 NovaSeparator（对标 q-item + q-item-section + q-icon）
    // rowWidth/compact 由实例化处传参：mini 收起态 56 宽且 label 置空（对标 q-drawer--mini 隐藏 label）
    component MenuRow: NovaItem {
        required property string rowLabel
        required property string rowIcon
        property bool rowActive: false
        property bool sepAfter: false
        property real rowWidth: 196
        width: rowWidth
        label: rowLabel
        icon: rowIcon
        active: rowActive
        clickable: true
        NovaSeparator {
            visible: sepAfter
            width: parent.width
        }
    }

    // Basic：50 行滚动列表（对标 v-for="n in 50" > Drawer N / 50）
    component FiftyRows: NovaScrollArea {
        property color textColor: "#FFFFFF"   // 对标 text-white（Basic 左抽屉）
        // S4 fit：组件语义撑满 Loader 内容区，取代手工 width/height 接线
        fit: true
        Column {
            width: parent.width
            Repeater {
                model: 50
                NovaText {
                    width: parent.width
                    text: "Drawer " + (index + 1) + " / 50"
                    typography: "body2"
                    color: textColor
                }
            }
        }
    }

    // 页面主体：15 段 Lorem（对标 v-for="n in 15" > <p>Lorem…</p>）
    component Lorem: NovaScrollArea {
        property string bodyText: ""
        property color textColor: "#FFFFFF"
        // S4 fit
        fit: true
        Column {
            width: parent.width - 24
            x: 12
            spacing: 12                       // 对标 <p> 段落间距
            Repeater {
                model: 15
                NovaText {
                    width: parent.width
                    text: bodyText
                    typography: "body2"
                    color: textColor
                }
            }
        }
    }

    // Header picture：在线底图 + 圆形在线头像 + 署名（对标 q-img absolute-top + q-avatar > img）
    component HeaderPicture: NovaImg {
        width: parent.width
        height: 150
        src: "https://cdn.quasar.dev/img/material.png"
        fit: "cover"
        noSpinner: true
        alt: "Drawer header picture"
        Column {
            anchors.left: parent.left
            anchors.bottom: parent.bottom
            anchors.margins: 12
            spacing: 2
            NovaAvatar {
                size: 56
                source: "https://cdn.quasar.dev/img/boy-avatar.png"
            }
            NovaText { text: "Razvan Stoenescu"; color: "#FFFFFF"; typography: "subtitle1" }
            NovaText { text: "@rstoenescu"; color: "#FFFFFF"; typography: "caption" }
        }
    }

    // Mini-slot：mini 收起态的彩色图标列（对标 q-drawer #mini 命名槽 + .mini-icon 四色）
    component MiniIcons: Column {
        width: parent.width
        spacing: 18
        Repeater {
            model: [
                { icon: "material:inbox", color: "#2196F3" },
                { icon: "material:star", color: "#FF9800" },
                { icon: "material:send", color: "#9C27B0" },
                { icon: "material:drafts", color: "#009688" }
            ]
            NovaIcon {
                required property var modelData
                anchors.horizontalCenter: parent.horizontalCenter
                icon: modelData.icon
                color: modelData.color
                size: 26
                monochrome: false
            }
        }
    }

    // 头图 + 导航菜单组合（Menu / Seamless / Overlay / Mini-* 共用）；
    // rows / compact / showPicture / showMenu 全由实例化处传参，inline component 作用域隔离。
    component ScrollMenu: NovaScrollArea {
        id: menuRoot
        property bool showPicture: false
        property bool showMenu: false
        property bool compact: false
        property var rows: []
        signal rowTapped()
        // S4 fit
        fit: true
        Column {
            width: parent.width
            Loader {
                width: parent.width
                height: 150
                visible: menuRoot.showPicture
                active: menuRoot.showPicture
                sourceComponent: HeaderPicture { }
            }
            NovaList {
                visible: menuRoot.showMenu
                width: parent.width
                padding: true
                Repeater {
                    model: menuRoot.rows
                    MenuRow {
                        required property var modelData
                        rowLabel: menuRoot.compact ? "" : modelData.label
                        rowIcon: modelData.icon
                        rowActive: modelData.active
                        sepAfter: modelData.sep
                        rowWidth: menuRoot.compact ? 56 : 196
                        onClicked: menuRoot.rowTapped()
                    }
                }
            }
        }
    }

    // ── 场景主体：containerized QLayout（全 Nova 组件）──
    NovaLayout {
        id: layout
        anchors.fill: parent
        // S1 view / S6 bg：一行语义声明取代 1.20.0 的 containerizedQlayout 状态位
        // 与 pageColor 手工接线，兑现 Quasar `q-layout view="hHh Lpr lff"`。
        view: "hHh Lpr lff"
        bg: root._pageBg

        NovaHeader {
            id: head
            // S2 elevated / S6 bg：官方 Basic.vue 的 q-header elevated + 语义 class
            elevated: true
            bg: root._headerBg
            NovaToolbar {
                width: parent.width
                height: parent.height
                color: "transparent"
                NovaBtn {
                    icon: "material:menu"
                    variant: "flat"
                    round: true
                    dense: true
                    size: "sm"
                    tint: "#FFFFFF"
                    a11yLabel: "Toggle left drawer"
                    onClicked: { root.leftOpen = !root.leftOpen; root.toggled() }
                }
                NovaToolbarTitle {
                    NovaText { text: root.headerTitle; color: "#FFFFFF"; typography: "subtitle1" }
                }
                NovaBtn {
                    visible: root._dual
                    icon: "material:menu"
                    variant: "flat"
                    round: true
                    dense: true
                    size: "sm"
                    tint: "#FFFFFF"
                    a11yLabel: "Toggle right drawer"
                    onClicked: { root.rightOpen = !root.rightOpen; root.toggled() }
                }
            }
        }

        // 左抽屉：Basic 双抽屉 / 导航菜单 / 头图 / mini / overlay 共用一份配方实例
        NovaDrawer {
            id: leftDrawer
            side: "left"
            size: root.drawerSize
            miniWidth: 56
            bordered: root.bordered
            breakpoint: root._effBreakpoint
            // 对标 Quasar :mini="!drawer || miniState"：mini 与 open 是两条独立状态
            mini: root._mini && root.miniState
            overlay: root._toOverlay
            open: root.leftOpen
            // S2 elevated / S6 bg：Basic.vue 左抽屉 `elevated class="bg-primary text-white"`
            elevated: root._dual
            bg: root._leftBg
            desktopMobileBehavior: root.desktopMobileBehavior
            keyboardDismissal: root.keyboardDismissal
            responsibilities: root.responsibilities
            // MiniMouseEvents.vue / MiniToOverlay.vue：@mouseenter="miniState=false" /
            // @mouseleave="miniState=true"，由 NovaDrawer.hovered 上报、宿主切 miniState。
            onHoveredChanged: if (root._miniMouse || root._miniOverlay) root.miniState = !leftDrawer.hovered

            // 内容 ①：Basic 50 行（bg-primary text-white）
            Loader {
                width: leftDrawer.width
                height: leftDrawer.height
                active: root._fifty
                sourceComponent: FiftyRows { textColor: NovaTheme.semanticText(root._leftText) }
            }

            // 内容 ②：头图 + 菜单（Header picture / With navigation menu / Seamless / Overlay / mini）
            // MiniSlot.vue 的 #mini 槽与默认槽互斥：收起态只渲染四色图标，不渲染菜单。
            Loader {
                width: leftDrawer.width
                height: leftDrawer.height
                active: !root._fifty && !(root._miniSlot && root._miniCollapsed)
                sourceComponent: ScrollMenu {
                    showPicture: root._picture
                    showMenu: root._menu
                    compact: root._miniCollapsed
                    rows: root._mini ? root._miniRows : root._navRows
                    onRowTapped: root.toggled()
                }
            }

            // 内容 ③：mini 命名槽（MiniSlot.vue · 只在收起态显示）
            Loader {
                width: leftDrawer.width
                y: 24
                active: root._miniSlot && root._miniCollapsed
                sourceComponent: MiniIcons { }
            }

            // 内容 ④：MiniClickEvent.vue 的 @click.capture（点 mini 抽屉切回 normal 模式）
            MouseArea {
                anchors.fill: parent
                z: 5
                enabled: root._miniByClick && root._miniCollapsed
                onClicked: { root.miniState = false; root.toggled() }
            }

            // 内容 ⑤：mini-click 的「切回 mini」按钮
            // 对标 q-mini-drawer-hide + q-btn dense round unelevated color="accent" icon="chevron_left"
            // （style="top:15px; right:-17px"），filled 圆钮白箭头，避免渲染成孤立小箭头。
            NovaBtn {
                visible: root._miniByClick && !root._miniCollapsed
                anchors.top: parent.top
                anchors.right: parent.right
                anchors.topMargin: 15
                anchors.rightMargin: -14
                icon: "material:chevron_left"
                variant: "filled"
                round: true
                dense: true
                size: "sm"
                tint: root._primary
                a11yLabel: "Back to mini mode"
                onClicked: { root.miniState = true; root.toggled() }
            }
        }

        // 右抽屉：Basic 双抽屉例（对标 QDrawer side="right"）
        NovaDrawer {
            id: rightDrawer
            visible: root._dual
            side: "right"
            size: root.drawerSize
            bordered: true
            breakpoint: root.breakpoint
            open: root.rightOpen
            // S3 show-if-above / S6 bg：官方 Basic.vue 右抽屉 show-if-above（桌面态默认显示）
            showIfAbove: true
            bg: root._rightBg
            Loader {
                width: rightDrawer.width
                height: rightDrawer.height
                active: root._dual
                sourceComponent: FiftyRows { textColor: NovaTheme.semanticText(root._pageText) }
            }
        }

        // 页面区：QPageContainer > QPage 语义由 NovaLayout.pageHost 承担（如实标注）
        NovaPage { Lorem { bodyText: root._lorem; textColor: NovaTheme.semanticText(root._pageText) } }
    }
}
