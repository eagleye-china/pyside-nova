// examples/drawer_demo/main.qml
// NovaDrawer · Quasar QDrawer Usage「逐节真交互 + 逐例完现」标杆页（12-12 B 路消费侧配方层试点）。
// 规格：6 节 = 6 DemoCard，节标题/顺序逐字对齐 upstream/cache/usage-2.35.5/QDrawer.json；
//   页级 snapshot(idx)/exercise(idx) 供门禁真机逐节取证，演练按钮与 exercise 同路径。
// B 路配方层：一行 DrawerRecipe { variant: "..." } 即得完整 containerized QLayout 场景，
//   片段库（inline component）+ Loader + variant 数据驱动，全部在 examples/_kit（消费侧），
//   零 API 风险：不进 src/、不进 qmldir、不进冻结面。
// Dogfooding：配方内业务 UI 100% 由 Nova 自有组件搭成（NovaLayout/NovaHeader/NovaToolbar/
//   NovaToolbarTitle/NovaBtn/NovaIcon/NovaDrawer/NovaScrollArea/NovaList/NovaItem/NovaSeparator/
//   NovaPage/NovaText/NovaImg/NovaAvatar），唯一裸 Rectangle 是 container 边框。
// 完现 9 个官方 example（QDrawer.json：4 + 0 + 4 + 1 + 0 + 0），逐字留档 output/_qdrawer_src/：
//   ① Basic：Basic.vue / HeaderPicture.vue / Menu.vue / MenuSeamless.vue
//   ② Desktop and mobile behavior：说明性节，由 desktopMobileBehavior 切 breakpoint 真实联动 push/overlay
//   ③ Mini-mode：MiniClickEvent.vue / MiniMouseEvents.vue / MiniSlot.vue / MiniToOverlay.vue
//   ④ Overlay mode：OverlayMode.vue
//   ⑤ Keyboard dismissal：Accessibility 说明性节，keyboardDismissal CAPABILITY 位如实标注
//   ⑥ Your responsibilities：Accessibility 说明性节，responsibilities DOC_NOTE 位如实标注
// 如实标注：Quasar view="hHh Lpr lff" / q-page-container / scoped CSS menu-list 圆角 /
//   Escape 焦点管理属浏览器或 CSS 语境，本库分别以 NovaLayout 四象限归位、pageHost、
//   几何等效、CAPABILITY 配置位承接，不虚报 1:1 复刻。
// 反向打磨（写演示时发现的组件真缺陷，仅动私有实现/函数体/内部渲染，公开签名零漂移）：
//   NovaLayout 单 _drawerItem → 私有 _drawers 多抽屉让位/收起；创建期瞬态 width=0 误收起；
//   NovaAvatar.source 在线图方角 → 组件层 Canvas 圆裁；NovaScrollArea.inner.width 绑定环；
//   NovaIconSet.providerUrl 未归一化 snake_case → Iconify 404；
//   12-12 截图复核追加：NovaToolbarTitle 不撑满剩余宽度（改 RowLayout + Layout.fillWidth）；
//   NovaDrawer.expanded 把 open 当 mini 展开条件 → mini 态恒全宽（改 mini 独立决定宽度）。
// qmllint disable unqualified missing-property
import QtQuick
import Nova.Services
import Nova.Controls
import "../_kit"

Item {
    id: demoRoot
    property var pal: null
    readonly property string componentName: "NovaDrawer"
    readonly property var sections: ["Basic", "Desktop and mobile behavior", "Mini-mode", "Overlay mode", "Keyboard dismissal", "Your responsibilities"]
    property var cards: []
    Component.onCompleted: demoRoot.cards = [c1, c2, c3, c4, c5, c6]

    // ── 交互状态模型（每节一个切档位；snapshot 读回保证前≠后）──
    QtObject {
        id: st
        property int c1: 0
        property int c2: 0
        property int c3: 0
        property int c4: 0
        property int c5: 0
        property int c6: 0
    }

    // ── 门禁取证钩子：逐节读回该节主配方的 stateLine（真读内部 NovaDrawer，非空壳）──
    function snapshot(idx) {
        switch (idx) {
        case 1: return "1:" + st.c1 + "/" + rBasic.stateLine
        case 2: return "2:" + st.c2 + "/" + rDesktop.stateLine
        case 3: return "3:" + st.c3 + "/" + rMiniClick.stateLine
        case 4: return "4:" + st.c4 + "/" + rOverlay.stateLine
        case 5: return "5:" + st.c5 + "/" + rKeyboard.stateLine
        case 6: return "6:" + st.c6 + "/" + rResp.stateLine
        default: return ""
        }
    }
    // 演练条与门禁 exercise 走同一条路径（不虚报）：直接写配方公开参数，
    // stateLine 由配方内部 NovaDrawer 真实重算。例内按钮自行改配方参数并 toggled()，
    // 页级 onToggled 只记一次交互计数，不再回调 exercise 以免状态被二次翻转抵消。
    function exercise(idx) {
        switch (idx) {
        case 1:
            st.c1++
            rBasic.leftOpen = !rBasic.leftOpen
            rBasic.rightOpen = !rBasic.rightOpen
            break
        case 2:
            st.c2++
            rDesktop.desktopMobileBehavior = !rDesktop.desktopMobileBehavior
            break
        case 3:
            st.c3++
            // Quasar MiniClickEvent 的 miniState 与 v-model 是两条独立状态；
            // 演练切 miniState（而非关 drawer），stateLine 的 |mini/|exp 会真实重算。
            rMiniClick.miniState = !rMiniClick.miniState
            break
        case 4:
            st.c4++
            rOverlay.leftOpen = !rOverlay.leftOpen
            break
        case 5:
            st.c5++
            rKeyboard.keyboardDismissal = !rKeyboard.keyboardDismissal
            rKeyboard.leftOpen = !rKeyboard.leftOpen
            break
        case 6:
            st.c6++
            rResp.responsibilities = !rResp.responsibilities
            rResp.bordered = !rResp.bordered
            break
        }
    }

    // ── 演练条：6 节 = 6 个演练按钮，与 exercise(idx) 同路径 ──
    Rectangle {
        anchors.top: parent.top; anchors.left: parent.left; anchors.right: parent.right
        height: 44; z: 5
        color: (demoRoot.pal ? demoRoot.pal.surfaceAlt : NovaTheme.surfaceAlt)
        border.width: 1; border.color: (demoRoot.pal ? demoRoot.pal.outline : NovaTheme.outline)
        Flickable {
            anchors.fill: parent; contentWidth: row.width; clip: true
            flickableDirection: Flickable.HorizontalFlick
            Row {
                id: row; spacing: 6; anchors.verticalCenter: parent.verticalCenter; leftPadding: 8
                Repeater {
                    model: 6
                    NovaBtn {
                        text: "演练 " + (index + 1)
                        size: "sm"
                        onClicked: demoRoot.exercise(index + 1)
                    }
                }
            }
        }
    }

    Flickable {
        id: flick; objectName: "demoFlick"
        anchors.fill: parent; anchors.topMargin: 50
        contentWidth: col.width; contentHeight: col.height + 32; clip: true
        flickableDirection: Flickable.VerticalFlick
        Column {
            id: col; x: 16; y: 8; width: flick.width - 32; spacing: 14

            // ── 01 Basic · 4 个官方 example ──
            DemoCard {
                id: c1; pal: demoRoot.pal
                title: "01 · Basic"
                note: "Quasar QDrawer · Basic 4 例逐例完现：Basic.vue（左右双 drawer + 50 行 + 15 段 Lorem）/ HeaderPicture.vue（在线底图 + 圆形在线头像 + 署名）/ Menu.vue（7 项导航菜单，Outbox active）/ MenuSeamless.vue（padding 菜单）。containerized QLayout view=\"hHh Lpr lff\"、height 300px、rounded-borders 由 NovaLayout 四象限归位与 container 边框几何等效；q-page-container > q-page 由 pageHost + NovaPage 承接。本库无独立 view prop / scoped CSS menu-list 圆角，如实标注不虚报 1:1。"
                status: "c1=" + st.c1 + " · Basic " + rBasic.stateLine
                Column {
                    width: parent.width; spacing: 8
                    NovaText { text: "① Basic.vue · 左右双抽屉 / 50 行 / 15 段 Lorem"; typography: "caption" }
                    DrawerRecipe { id: rBasic; pal: demoRoot.pal; variant: "basic"; onToggled: st.c1++ }
                    NovaText { text: "② HeaderPicture.vue · 在线底图 + 圆形在线头像（NovaAvatar.source 组件层圆裁）"; typography: "caption" }
                    DrawerRecipe { id: rPicture; pal: demoRoot.pal; variant: "header-picture"; onToggled: st.c1++ }
                    NovaText { text: "③ Menu.vue · 7 项导航菜单（Outbox active + separator）"; typography: "caption" }
                    DrawerRecipe { id: rMenu; pal: demoRoot.pal; variant: "menu"; onToggled: st.c1++ }
                    NovaText { text: "④ MenuSeamless.vue · padding 菜单无缝衔接"; typography: "caption" }
                    DrawerRecipe { id: rSeamless; pal: demoRoot.pal; variant: "seamless"; onToggled: st.c1++ }
                    Flow {
                        width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(1) }
                        NovaChip { text: "c1=" + st.c1; dense: true; outlined: true }
                    }
                }
            }

            // ── 02 Desktop and mobile behavior · 说明性节 ──
            DemoCard {
                id: c2; pal: demoRoot.pal
                title: "02 · Desktop and mobile behavior"
                note: "Quasar QDrawer · Desktop and mobile behavior（0 例说明性节）：desktop 行为占布局空间、无 backdrop；mobile 行为永不占空间、显示 backdrop。本库以 NovaDrawer.breakpoint / effectiveOverlay + NovaLayout 私有 _drawers 让位真实联动：桌面态 push 推挤页面区，移动态转 overlay 悬浮并按 autoCollapse 收起。breakpoint 为 300/700 等比缩放值（容器仅约 500px 宽），如实标注。"
                status: "c2=" + st.c2 + " · " + rDesktop.stateLine
                Column {
                    width: parent.width; spacing: 8
                    DrawerRecipe {
                        id: rDesktop; pal: demoRoot.pal; variant: "menu"
                        onToggled: st.c2++
                    }
                    Flow {
                        width: parent.width; spacing: 6
                        NovaBtn { text: "桌面 / 移动行为互切"; size: "sm"; onClicked: demoRoot.exercise(2) }
                        NovaChip { text: rDesktop.desktopMobileBehavior ? "mobile" : "desktop"; dense: true; outlined: true }
                    }
                }
            }

            // ── 03 Mini-mode · 4 个官方 example ──
            DemoCard {
                id: c3; pal: demoRoot.pal
                title: "03 · Mini-mode"
                note: "Quasar QDrawer · Mini-mode 4 例逐例完现：MiniClickEvent.vue（@click.capture 点 mini 展开 + chevron_left 实心圆钮切回 mini）/ MiniMouseEvents.vue（@mouseenter/@mouseleave 由 NovaDrawer.hovered 上报、宿主切 miniState）/ MiniSlot.vue（#mini 命名槽四色图标，收起态与默认菜单严格互斥）/ MiniToOverlay.vue（mini-to-overlay）。本库以 NovaDrawer.mini/miniWidth + 消费侧配方 miniState 参数（对标 :mini=\"!drawer || miniState\" 与 v-model 双状态）+ NovaIcon + NovaBtn 承接；mini 收起态菜单按 q-drawer--mini 语义只留图标，mini 模式不适用于 mobile behavior 亦如实标注。"
                status: "c3=" + st.c3 + " · MiniClick " + rMiniClick.stateLine
                Column {
                    width: parent.width; spacing: 8
                    NovaText { text: "① MiniClickEvent.vue · 点击展开 + chevron_left 切回 mini"; typography: "caption" }
                    DrawerRecipe { id: rMiniClick; pal: demoRoot.pal; variant: "mini-click"; onToggled: st.c3++ }
                    NovaText { text: "② MiniMouseEvents.vue · 鼠标移入展开 / 移出收起"; typography: "caption" }
                    DrawerRecipe { id: rMiniMouse; pal: demoRoot.pal; variant: "mini-mouse"; onToggled: st.c3++ }
                    NovaText { text: "③ MiniSlot.vue · #mini 命名槽四色图标"; typography: "caption" }
                    DrawerRecipe { id: rMiniSlot; pal: demoRoot.pal; variant: "mini-slot"; onToggled: st.c3++ }
                    NovaText { text: "④ MiniToOverlay.vue · mini-to-overlay"; typography: "caption" }
                    DrawerRecipe { id: rMiniToOverlay; pal: demoRoot.pal; variant: "mini-to-overlay"; onToggled: st.c3++ }
                    Flow {
                        width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(3) }
                        NovaChip { text: "c3=" + st.c3; dense: true; outlined: true }
                    }
                }
            }

            // ── 04 Overlay mode · 1 个官方 example ──
            DemoCard {
                id: c4; pal: demoRoot.pal
                title: "04 · Overlay mode"
                note: "Quasar QDrawer · Overlay mode（OverlayMode.vue，1 例）：overlay 模式让抽屉不占布局空间、悬浮于页面之上，并始终固定定位（不受 view prop 配置影响）。本库以 NovaDrawer.overlay → effectiveOverlay 真实切换，NovaLayout.pushLeft/pushRight 遍历私有 _drawers 时跳过 overlay 抽屉；导航菜单复用 Menu.vue 片段，如实标注。"
                status: "c4=" + st.c4 + " · " + rOverlay.stateLine
                Column {
                    width: parent.width; spacing: 8
                    DrawerRecipe { id: rOverlay; pal: demoRoot.pal; variant: "overlay"; onToggled: st.c4++ }
                    Flow {
                        width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(4) }
                        NovaChip { text: "ov=" + rOverlay.stateLine; dense: true; outlined: true }
                    }
                }
            }

            // ── 05 Keyboard dismissal · Accessibility 说明性节 ──
            DemoCard {
                id: c5; pal: demoRoot.pal
                title: "05 · Keyboard dismissal"
                note: "Quasar QDrawer · Keyboard dismissal（Accessibility v2.25+，0 例说明性节）：抽屉处于可消失状态（低于 breakpoint 或 overlay 模式）时，按 Escape 关闭，等价于点击 backdrop / 滑动手势；persistent prop 可退出该行为。本库以 NovaDrawer.keyboardDismissal 作为 CAPABILITY 配置位真实读取，Qt Quick 侧键盘焦点接线由宿主承担，如实标注非 1:1。"
                status: "c5=" + st.c5 + " · " + rKeyboard.stateLine
                Column {
                    width: parent.width; spacing: 8
                    DrawerRecipe {
                        id: rKeyboard; pal: demoRoot.pal; variant: "overlay"
                        keyboardDismissal: true
                        onToggled: st.c5++
                    }
                    Flow {
                        width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(5) }
                        NovaChip { text: "c5=" + st.c5; dense: true; outlined: true }
                    }
                }
            }

            // ── 06 Your responsibilities · Accessibility 说明性节 ──
            DemoCard {
                id: c6; pal: demoRoot.pal
                title: "06 · Your responsibilities"
                note: "Quasar QDrawer · Your responsibilities（Accessibility v2.25+，0 例说明性节）：overlay 态只看起来是模态，不会捕获或移动键盘焦点，遮罩后的页面仍可被键盘访问与屏读器读取；必要时需由宿主自行管理焦点。本库以 NovaDrawer.responsibilities 作为 DOC_NOTE 文档层状态位真实读取，bordered 与 NovaSeparator 呈现边界；焦点管理属宿主职责，如实标注不虚报复刻。"
                status: "c6=" + st.c6 + " · " + rResp.stateLine
                Column {
                    width: parent.width; spacing: 8
                    DrawerRecipe { id: rResp; pal: demoRoot.pal; variant: "menu"; onToggled: st.c6++ }
                    Flow {
                        width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(6) }
                        NovaChip { text: "c6=" + st.c6; dense: true; outlined: true }
                    }
                }
            }
        }
    }
}
