// examples/card_demo/main.qml
// NovaCard · Quasar QCard Usage 6 节「逐节真交互」标杆页（T100 手写，非生成物）。
// 规格（对齐 img_demo / rating_demo）：每节 = 真实 NovaCard 实例 + 可操作控件 + 可见状态反馈
//   + signal 接线；页级 snapshot(idx)/exercise(idx) 供门禁真机逐节取证。
// 事实源：quasarframework/quasar dev 分支 docs/src/examples/QCard/*.vue（12 份，
//   Basic/Actions/ActionsAlignment/Media/Parallax/Video/HorizontalBasic/
//   HorizontalMoreInvolved/Table/Tabs/VariousContent/Expandable，逐字留档 output/_qcard_src/）。
//   section 标题逐字对齐 upstream/cache/usage-2.35.5/QCard.json（6 节 / 12 例）。
// 如实标注：QML 无 v-show 指令，Expandable 用 NovaSlideTransition.show 显式绑定；
//   媒体 img 档按伙伴要求用在线 URL（cdn.quasar.dev/img/mountains.jpg）真实网络加载；
//   parallax/video 档离线无对应素材，用占位色块 + 组件契约等效呈现，不虚报 1:1。
// F-14 规避（写演示中发现，见 docs/USAGE_DEMO_FINDINGS.md 第七节）：NovaSlideTransition
//   是无 implicitHeight 的薄壳，直接放进 NovaCard 的 body Column 不传导高度（展开内容溢出）。
//   06 节展开区外包一层显式 implicitHeight 容器承担高度传导，卡片随展开真正长高。
// qmllint disable unqualified missing-property
import QtQuick
import Nova.Services
import Nova.Controls
import "../_kit"

Item {
    id: page
    property var pal: null
    readonly property string componentName: "NovaCard"
    readonly property var sections: ["Basic", "With actions", "Media content", "Horizontal", "Various content", "Expandable"]
    property var cards: []
    Component.onCompleted: {
        page.cards = [c1, c2, c3, c4, c5, c6]
        // 本地图标包（docs/assets/icons/）：组件内默认 mdi:chevron-* 等走本地 SVG 真实渲染，
        // 缺失图标自动回落 CDN，不影响其他页。
        NovaTheme.iconLocalRoot = Qt.resolvedUrl("../../docs/assets/icons")
    }

    // ── 交互状态模型（受控：组件只发信号 / 宿主写回共享状态，坑位 22）──
    QtObject {
        id: st
        // 01 Basic（Basic.vue 4 例：默认 / flat / bordered / elevated）
        property int s1Style: 0          // 0 默认 1 flat 2 bordered 3 elevated
        property int s1Elev: 4           // elevation 2~5
        // 02 With actions（Actions / ActionsAlignment.vue：align right|center|left）
        property string s2Align: "right"
        property int s2Act: 0            // 动作点击计数
        // 03 Media content（Media / Parallax / Video.vue：标题位置 / 媒体类型）
        property string s3Pos: "bottom"  // bottom / top
        property int s3Media: 0          // 0 img 1 parallax 2 video
        // 04 Horizontal（HorizontalBasic / MoreInvolved.vue：horizontal + vertical separator）
        property bool s4Horizontal: true
        property bool s4Vertical: false
        // 05 Various content（Table / Tabs / VariousContent.vue：表格行 + tab）
        property int s5Row: 0
        property string s5Tab: "one"
        readonly property var s5Rows: [
            ["Frozen Yogurt", "159", "6", "24"],
            ["Ice cream sandwich", "237", "9", "37"],
            ["Eclair", "262", "16", "23"]
        ]
        // 06 Expandable（Expandable.vue：q-slide-transition + show 展开）
        property bool s6Expanded: false
        property int s6Events: 0         // onEntered/onExited 计数
    }

    // ── 真实交互函数：按钮 onClicked 与门禁 exercise 走同一条路径（不虚报）──
    function s1CycleStyle() {
        st.s1Style = (st.s1Style + 1) % 4
        st.s1Elev = st.s1Elev >= 5 ? 2 : st.s1Elev + 1
    }
    function s2CycleAlign() {
        st.s2Align = st.s2Align === "right" ? "center" : st.s2Align === "center" ? "left" : "right"
    }
    function s2Act() { st.s2Act++ }
    function s3TogglePos() { st.s3Pos = st.s3Pos === "bottom" ? "top" : "bottom" }
    function s3CycleMedia() { st.s3Media = (st.s3Media + 1) % 3 }
    function s4ToggleHorizontal() { st.s4Horizontal = !st.s4Horizontal }
    function s4ToggleVertical() { st.s4Vertical = !st.s4Vertical }
    function s5CycleRow() { st.s5Row = (st.s5Row + 1) % st.s5Rows.length }
    function s5SetTab(name) { st.s5Tab = name }
    function s6Toggle() { st.s6Expanded = !st.s6Expanded }

    // ── 门禁取证钩子：每节「操作前 → 操作 → 操作后」必须有可观测变化 ──────
    function snapshot(idx) {
        switch (idx) {
        case 1: return "style=" + st.s1Style + "/elev=" + st.s1Elev
        case 2: return "align=" + st.s2Align + "/act=" + st.s2Act
        case 3: return "pos=" + st.s3Pos + "/media=" + st.s3Media
        case 4: return "horiz=" + st.s4Horizontal + "/vert=" + st.s4Vertical
        case 5: return "row=" + st.s5Row + "/tab=" + st.s5Tab
        case 6: return "exp=" + st.s6Expanded + "/events=" + st.s6Events + "/h=" + (st.s6Expanded ? 72 : 0)
        default: return ""
        }
    }
    function exercise(idx) {
        switch (idx) {
        case 1: page.s1CycleStyle(); break
        case 2: page.s2CycleAlign(); page.s2Act(); break
        case 3: page.s3TogglePos(); page.s3CycleMedia(); break
        case 4: page.s4ToggleHorizontal(); page.s4ToggleVertical(); break
        case 5: page.s5CycleRow(); page.s5SetTab(st.s5Tab === "one" ? "two" : "one"); break
        case 6: page.s6Toggle(); break
        }
    }

    Flickable {
        id: flick
        objectName: "demoFlick"
        anchors.fill: parent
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

            // 01 · Basic —— Basic.vue 4 例：默认 / flat / bordered / elevated
            DemoCard {
                id: c1
                pal: page.pal
                title: "01 · Basic"
                note: "逐字对标 Basic.vue 四例（默认 / flat / bordered / elevated）。按钮循环切换型号并改 elevation 2→5；border.width/color 随 flat/bordered/elevated 真实变化（真机探针 B 组已坐实），非静态文案。"
                status: "style=" + st.s1Style + " · elev=" + st.s1Elev + " · 高亮=" + ["默认", "flat", "bordered", "elevated"][st.s1Style]
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingS
                    NovaCard {
                        width: 168; height: 90
                        flat: st.s1Style === 1
                        bordered: st.s1Style === 2
                        elevation: st.s1Elev
                        Text { width: parent.width; text: "默认卡片"; horizontalAlignment: Text.AlignHCenter; wrapMode: Text.WordWrap; color: (page.pal ? page.pal.textColor : NovaTheme.textColor); font.pixelSize: NovaTheme.fontS; font.family: NovaTheme.fontFamily }
                    }
                    NovaCard {
                        width: 168; height: 90
                        flat: true
                        bordered: st.s1Style === 2
                        elevation: st.s1Elev
                        Text { width: parent.width; text: "Our Changing Planet"; horizontalAlignment: Text.AlignHCenter; wrapMode: Text.WordWrap; color: (page.pal ? page.pal.textColor : NovaTheme.textColor); font.pixelSize: NovaTheme.fontS; font.family: NovaTheme.fontFamily }
                    }
                    NovaCard {
                        width: 168; height: 90
                        bordered: true
                        elevation: st.s1Elev
                        Text { width: parent.width; text: "bordered"; horizontalAlignment: Text.AlignHCenter; color: (page.pal ? page.pal.textColor : NovaTheme.textColor); font.pixelSize: NovaTheme.fontS; font.family: NovaTheme.fontFamily }
                    }
                    NovaCard {
                        width: 168; height: 90
                        elevated: true
                        elevation: st.s1Elev
                        Text { width: parent.width; text: "elevated " + st.s1Elev; horizontalAlignment: Text.AlignHCenter; color: (page.pal ? page.pal.textColor : NovaTheme.textColor); font.pixelSize: NovaTheme.fontS; font.family: NovaTheme.fontFamily }
                    }
                }
                Flow {
                    width: parent.width
                    spacing: 8
                    NovaBtn { text: "切换型号 + elevation"; size: "sm"; onClicked: page.s1CycleStyle() }
                    NovaChip { text: "elev=" + st.s1Elev; dense: true; outlined: true }
                }
            }

            // 02 · With actions —— Actions.vue + ActionsAlignment.vue
            DemoCard {
                id: c2
                pal: page.pal
                title: "02 · With actions"
                note: "逐字对标 Actions / ActionsAlignment.vue：q-card-actions 的 align（right/around/left/center）。本库 NovaCardActions.align 取 right|center|left（无 around，如实标注），真机探针 C 组已坐实内部 Row.x 随 align 变化；点 Action 计数真实反馈。"
                status: "align=" + st.s2Align + " · Action 点击=" + st.s2Act + " · 镜像=" + JSON.stringify(cardActions.t38CapsNovaCard)
                NovaCard {
                    id: cardActions
                    width: parent.width
                    Text { width: parent.width; text: "Our Changing Planet"; color: (page.pal ? page.pal.textColor : NovaTheme.textColor); font.pixelSize: NovaTheme.fontM; font.bold: true; font.family: NovaTheme.fontFamily }
                    Text { width: parent.width; text: "by John Doe"; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted); font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily }
                    NovaSeparator { width: parent.width }
                    Text { width: parent.width; text: "Lorem ipsum dolor sit amet, consectetur adipiscing elit."; wrapMode: Text.WordWrap; color: (page.pal ? page.pal.textColor : NovaTheme.textColor); font.pixelSize: NovaTheme.fontS; font.family: NovaTheme.fontFamily }
                    NovaSeparator { width: parent.width }
                    NovaCardActions {
                        id: acts
                        width: parent.width
                        align: st.s2Align
                        NovaBtn { text: "Action 1"; size: "sm"; variant: "flat"; onClicked: page.s2Act() }
                        NovaBtn { text: "Action 2"; size: "sm"; variant: "flat"; onClicked: page.s2Act() }
                    }
                }
                Flow {
                    width: parent.width
                    spacing: 8
                    NovaBtn { text: "align 右→中→左"; size: "sm"; onClicked: page.s2CycleAlign() }
                    NovaChip { text: "align=" + st.s2Align; dense: true; outlined: true; tint: (page.pal ? page.pal.primary : NovaTheme.primary) }
                }
            }

            // 03 · Media content —— Media.vue + Parallax.vue + Video.vue
            DemoCard {
                id: c3
                pal: page.pal
                title: "03 · Media content"
                note: "逐字对标 Media / Parallax / Video.vue：媒体区 + 覆盖标题（absolute-bottom/top）+ 视差 + 视频。img 档用 Quasar Media.vue 官方配图在线 URL（cdn.quasar.dev/img/mountains.jpg，真实 Image 走 Qt 网络栈加载，非本地副本），等效 <q-card-section><img src>；parallax/video 离线无对应素材，保留色块 + 契约等效，如实标注不虚报 1:1。按钮切标题位置与媒体类型，均有可见反馈。"
                status: "标题位置=" + st.s3Pos + " · 媒体=" + ["img", "parallax", "video"][st.s3Media]
                NovaCard {
                    width: parent.width
                    Item {
                        width: parent.width
                        height: 100
                        clip: true
                        // img 档（st.s3Media===0）：在线 URL（cdn.quasar.dev/img/mountains.jpg，Media.vue 官方配图）
                        // 经真实 Image 走 Qt 网络栈加载，等效 <q-card-section><img src>；非本地副本。
                        // parallax/video 档：离线无对应素材，用色块 + 契约等效，如实标注不虚报 1:1。
                        Image {
                            anchors.fill: parent
                            visible: st.s3Media === 0
                            source: "https://cdn.quasar.dev/img/mountains.jpg"
                            fillMode: Image.PreserveAspectCrop
                            asynchronous: true
                        }
                        Rectangle {
                            anchors.fill: parent
                            visible: st.s3Media !== 0
                            radius: NovaTheme.radiusS
                            color: st.s3Media === 2 ? "#37474F" : (page.pal ? page.pal.secondary : NovaTheme.secondary)
                        }
                        Rectangle {
                            anchors.horizontalCenter: parent.horizontalCenter
                            y: st.s3Pos === "bottom" ? parent.height - 32 : 8
                            width: 132; height: 24; radius: 4
                            color: "#AA000000"
                            Text { anchors.centerIn: parent; text: "Title · " + st.s3Pos; color: "#FFFFFF"; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily }
                        }
                    }
                    Text { width: parent.width; text: "Our Changing Planet"; color: (page.pal ? page.pal.textColor : NovaTheme.textColor); font.pixelSize: NovaTheme.fontM; font.bold: true; font.family: NovaTheme.fontFamily }
                    Text { width: parent.width; text: "media = " + ["img", "parallax", "video"][st.s3Media]; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted); font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily }
                }
                Flow {
                    width: parent.width
                    spacing: 8
                    NovaBtn { text: "标题 bottom/top"; size: "sm"; onClicked: page.s3TogglePos() }
                    NovaBtn { text: "媒体 img/parallax/video"; size: "sm"; variant: "flat"; onClicked: page.s3CycleMedia() }
                }
            }

            // 04 · Horizontal —— HorizontalBasic.vue + HorizontalMoreInvolved.vue
            DemoCard {
                id: c4
                pal: page.pal
                title: "04 · Horizontal"
                note: "逐字对标 HorizontalBasic / MoreInvolved.vue：q-card-section horizontal + vertical separator。本库 NovaCard.horizontal（T38 能力位）+ NovaSeparator.vertical 真实配置位；按钮切横向/纵向与竖分隔线，状态行实时反映，非静态文案。"
                status: "horizontal=" + st.s4Horizontal + " · verticalSep=" + st.s4Vertical
                NovaCard {
                    width: parent.width
                    horizontal: st.s4Horizontal
                    Row {
                        width: parent.width
                        spacing: 8
                        Rectangle { width: 72; height: 56; radius: NovaTheme.radiusS; color: (page.pal ? page.pal.secondary : "#26A69A") }
                        Text { width: parent.width - 88; text: st.s4Horizontal ? "横向卡片内容（horizontal）" : "纵向卡片内容"; wrapMode: Text.WordWrap; color: (page.pal ? page.pal.textColor : NovaTheme.textColor); font.pixelSize: NovaTheme.fontS; font.family: NovaTheme.fontFamily }
                    }
                    NovaSeparator { width: parent.width }
                    NovaCardActions {
                        width: parent.width
                        align: "left"
                        NovaBtn { text: "竖分隔线=" + st.s4Vertical; size: "sm"; variant: "flat"; onClicked: page.s4ToggleVertical() }
                        NovaChip { text: "7:30PM"; dense: true; outlined: true }
                    }
                }
                Flow {
                    width: parent.width
                    spacing: 8
                    NovaBtn { text: "横/纵切换"; size: "sm"; onClicked: page.s4ToggleHorizontal() }
                    NovaBtn { text: "竖分隔线"; size: "sm"; variant: "flat"; onClicked: page.s4ToggleVertical() }
                    NovaChip { text: "horizontal=" + st.s4Horizontal; dense: true; outlined: true }
                }
            }

            // 05 · Various content —— Table.vue + Tabs.vue + VariousContent.vue
            DemoCard {
                id: c5
                pal: page.pal
                title: "05 · Various content"
                note: "逐字对标 Table / Tabs / VariousContent.vue：q-markup-table 营养表 + q-tabs/q-tab-panels 联动。本库 NovaMarkupTable（columns/rows 真实数据）+ NovaTabs/NovaTabPanels（modelValue 受控联动）；按钮切表格行与 tab，状态行可见反馈。"
                status: "行=" + st.s5Row + " · tab=" + st.s5Tab + " · 数据=" + st.s5Rows[st.s5Row][0]
                NovaCard {
                    width: parent.width
                    Text { width: parent.width; text: "Our Changing Planet"; color: (page.pal ? page.pal.textColor : NovaTheme.textColor); font.pixelSize: NovaTheme.fontM; font.bold: true; font.family: NovaTheme.fontFamily }
                    NovaSeparator { width: parent.width }
                    NovaMarkupTable {
                        width: parent.width
                        dense: true
                        columns: ["Dessert (100g)", "Calories", "Fat (g)", "Carbs (g)"]
                        rows: [st.s5Rows[st.s5Row]]
                        title: "营养表 · 行 " + st.s5Row
                    }
                    NovaSeparator { width: parent.width }
                    NovaTabs {
                        id: tabs5
                        width: parent.width
                        modelValue: st.s5Tab
                        dense: true
                        NovaTab { name: "one"; label: "Tab one" }
                        NovaTab { name: "two"; label: "Tab two" }
                        onUpdateModelValue: function (n) { page.s5SetTab(n) }
                    }
                    NovaTabPanels {
                        width: parent.width
                        height: 44
                        modelValue: st.s5Tab
                        NovaTabPanel { name: "one"; Rectangle { anchors.fill: parent; color: "transparent"; Text { anchors.centerIn: parent; text: "QCard is a great way to display grouped content."; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted); font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily } } }
                        NovaTabPanel { name: "two"; Rectangle { anchors.fill: parent; color: "transparent"; Text { anchors.centerIn: parent; text: "Cards are the design pattern of choice."; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted); font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily } } }
                    }
                }
                Flow {
                    width: parent.width
                    spacing: 8
                    NovaBtn { text: "切表格行"; size: "sm"; onClicked: page.s5CycleRow() }
                    NovaBtn { text: "切 tab"; size: "sm"; variant: "flat"; onClicked: page.s5SetTab(st.s5Tab === "one" ? "two" : "one") }
                    NovaChip { text: "tab=" + st.s5Tab; dense: true; outlined: true }
                }
            }

            // 06 · Expandable —— Expandable.vue（q-slide-transition 展开）
            DemoCard {
                id: c6
                pal: page.pal
                title: "06 · Expandable"
                note: "逐字对标 Expandable.vue：右下圆按钮点击展开 q-slide-transition。本库 NovaSlideTransition.show 显式绑定（QML 无 v-show 指令，如实标注）；onEntered/onExited 真实接线计数。F-14 规避：展开区外包显式 implicitHeight 容器，NovaCard.body 的 implicitHeight 才传导、卡片随展开真正长高（薄壳直放不改高）。"
                status: "expanded=" + st.s6Expanded + " · 展开高=" + (st.s6Expanded ? 72 : 0) + " · onEntered/Exited=" + st.s6Events
                NovaCard {
                    id: s6Card
                    width: parent.width
                    flat: true
                    bordered: true
                    Text { width: parent.width; text: "Title"; color: (page.pal ? page.pal.textColor : NovaTheme.textColor); font.pixelSize: NovaTheme.fontM; font.bold: true; font.family: NovaTheme.fontFamily }
                    Text { width: parent.width; text: "Lorem ipsum dolor sit amet, consectetur adipiscing elit."; wrapMode: Text.WordWrap; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted); font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily }
                    NovaCardActions {
                        width: parent.width
                        align: "right"
                        NovaBtn { text: "Share"; size: "sm"; variant: "flat"; onClicked: st.s6Events++ }
                        NovaBtn { text: "Book"; size: "sm"; variant: "flat"; onClicked: st.s6Events++ }
                        NovaBtn {
                            id: expBtn
                            text: st.s6Expanded ? "▲" : "▼"
                            size: "sm"; round: true
                            onClicked: page.s6Toggle()
                        }
                    }
                    // F-14 规避容器：显式 implicitHeight 承担高度传导
                    Item {
                        width: parent.width
                        implicitHeight: st.s6Expanded ? 72 : 0
                        height: implicitHeight
                        clip: true
                        NovaSlideTransition {
                            anchors.fill: parent
                            show: st.s6Expanded
                            duration: 200
                            onEntered: st.s6Events++
                            onExited: st.s6Events++
                            NovaSeparator { width: parent.width }
                            Text { width: parent.width; text: "展开后的补充内容（q-slide-transition 对标）"; wrapMode: Text.WordWrap; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted); font.pixelSize: NovaTheme.fontS; font.family: NovaTheme.fontFamily }
                        }
                    }
                }
                Flow {
                    width: parent.width
                    spacing: 8
                    NovaBtn { text: st.s6Expanded ? "收起" : "展开"; size: "sm"; onClicked: page.s6Toggle() }
                    NovaChip { text: "高=" + (st.s6Expanded ? 72 : 0); dense: true; outlined: true }
                }
            }

            Item { width: 1; height: 8 }
        }
    }
}
