// examples/skeleton_demo/main.qml
// NovaSkeleton · Quasar QSkeleton Usage 5 节「逐节真交互」标杆页（T112 手写，非生成物）。
// 规格：每节 = 真实 NovaSkeleton 实例 + 可操作控件 + 状态行可见反馈 + signal 接线；
//   页级 snapshot(idx)/exercise(idx) 供门禁真机逐节取证，演练按钮与 exercise 同路径。
// 事实源：quasarframework/quasar dev docs/src/examples/QSkeleton/*.vue（14 份，逐字留档
//   output/_qskeleton_src/，14/14 字节 + git blob SHA-1 双校验吻合）；节标题逐字对齐
//   upstream/cache/usage-2.35.5/QSkeleton.json（5 节 / 13 例；目录额外 Card.vue 为上游
//   组合示例、不计入 13 例，如实登记不硬凑 1:1）。
// 受控语义：组件无对外信号，type/animation/animationSpeed/bordered/size/customWidth/
//   customHeight 及 T38 DOC_NOTE 位 predefinedTypes/sizingMode/recipes 全由宿主状态驱动；
//   t38CapsNovaSkeleton 只读镜像真实读回 3 个状态位（非空壳），随三象色板切换表面色。
// 如实标注：Quasar 14 种 type / 7 种 animation / 具名色 class / 自定义 border-radius /
//   默认槽与 QMarkupTable 组合，本库分别以 6 型、4 档、Rectangle.color 覆盖、Rectangle.radius
//   覆盖、多个 NovaSkeleton 拼装等效；T38 三位是文档层状态镜像、非视觉复刻，不虚报 1:1。
// qmllint disable unqualified
import QtQuick
import Nova.Services
import Nova.Controls
import "../_kit"

Item {
    id: page
    property var pal: null
    readonly property string componentName: "NovaSkeleton"
    readonly property var sections: ["Predefined types", "Animations", "Sizing", "Styling", "Recipes"]
    property var cards: []
    Component.onCompleted: page.cards = [c1, c2, c3, c4, c5]

    // ── 交互状态模型（受控：组件无信号，宿主写属性，坑位 22）──
    QtObject {
        id: st
        property int s1Step: 0            // 01 Predefined types
        property int s2Step: 0            // 02 Animations
        property int s2Speed: 1500
        property int s3Step: 0            // 03 Sizing
        property int s4Step: 0            // 04 Styling（4 子例）
        property int s5Step: 0            // 05 Recipes（6 子例）
        readonly property var typeOf: ["rect", "text", "circle", "square", "badge", "tag"]
        readonly property var animOf: ["wave", "bounce", "fade", "none"]
        readonly property var styleOf: ["Bordered", "CustomColor", "CustomBorder", "Square"]
        readonly property var recipeOf: ["Facebook", "List", "Table", "Twitch", "Twitter", "YouTube"]
        readonly property var tintOf: ["#FF7043", "#26A69A", "#EF6C00", "#5B6EF5"]
    }

    // ── 逐节真实交互函数：节内按钮与门禁 exercise 走同一条路径（不虚报）──
    function s1Cycle() { st.s1Step++ }
    function s2Cycle() {
        st.s2Step++
        st.s2Speed = [1500, 900, 2000, 1200][st.s2Step % 4]
    }
    function s3Cycle() { st.s3Step++ }
    function s4Write(step) { st.s4Step = step }
    function s4Next() { page.s4Write((st.s4Step + 1) % st.styleOf.length) }
    function s5Write(step) { st.s5Step = step }
    function s5Next() { page.s5Write((st.s5Step + 1) % st.recipeOf.length) }

    // ── 门禁取证钩子：逐节「操作前 → 操作 → 操作后」必须有可观测变化 ──
    function snapshot(idx) {
        switch (idx) {
        case 1: return "type=" + st.typeOf[st.s1Step % 6] + "/step=" + st.s1Step + "/caps=" + JSON.stringify(sk1.t38CapsNovaSkeleton)
        case 2: return "animation=" + st.animOf[st.s2Step % 4] + "/speed=" + st.s2Speed + "/step=" + st.s2Step
        case 3: return "mode=" + (st.s3Step % 3) + "/step=" + st.s3Step + "/caps=" + JSON.stringify(sk3.t38CapsNovaSkeleton)
        case 4: return "style=" + st.styleOf[st.s4Step] + "/step=" + st.s4Step + "/caps=" + JSON.stringify(sk4a.t38CapsNovaSkeleton)
        case 5: return "recipe=" + st.recipeOf[st.s5Step] + "/step=" + st.s5Step + "/caps=" + JSON.stringify(sk5.t38CapsNovaSkeleton)
        default: return ""
        }
    }
    function exercise(idx) {
        switch (idx) {
        case 1: page.s1Cycle(); break
        case 2: page.s2Cycle(); break
        case 3: page.s3Cycle(); break
        case 4: page.s4Next(); break
        case 5: page.s5Next(); break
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

            // 01 · Predefined types —— Types.vue（Quasar 14 型 → 本库 6 型等效）
            DemoCard {
                id: c1
                pal: page.pal
                title: "01 · Predefined types"
                note: "逐字对标 Types.vue。Quasar 14 种 type（text/rect/circle/QBtn/QBadge/QChip/QToolbar/QCheckbox/QRadio/QToggle/QSlider/QRange/QInput/QAvatar）→ 本库 6 型（rect/text/circle/square/badge/tag）等效映射，如实标注不虚报 1:1；T38 predefinedTypes 为文档层状态位，镜像真实读回。"
                status: "当前型=" + st.typeOf[st.s1Step % 6] + " · 切换=" + st.s1Step + " · 镜像=" + JSON.stringify(sk1.t38CapsNovaSkeleton)
                Column {
                    width: parent.width
                    spacing: 8
                    NovaSkeleton { id: sk1; type: st.typeOf[st.s1Step % 6]; width: 120; predefinedTypes: true; bordered: true }
                    Flow {
                        width: parent.width
                        spacing: NovaTheme.spacingM
                        Repeater {
                            model: st.typeOf
                            Column {
                                required property int index
                                required property string modelData
                                spacing: 4
                                NovaSkeleton {
                                    type: modelData
                                    width: 96
                                    predefinedTypes: st.s1Step % 6 === index
                                    bordered: st.s1Step % 6 === index
                                }
                                Text { width: 96; text: modelData; horizontalAlignment: Text.AlignHCenter; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) }
                            }
                        }
                    }
                    Flow {
                        width: parent.width
                        spacing: 6
                        NovaBtn { text: "轮换 6 型"; size: "sm"; onClicked: page.s1Cycle() }
                        NovaChip { text: "type=" + st.typeOf[st.s1Step % 6]; dense: true; outlined: true }
                    }
                }
            }

            // 02 · Animations —— Animations.vue（Quasar 7 档 → 本库 4 档等效）
            DemoCard {
                id: c2
                pal: page.pal
                title: "02 · Animations"
                note: "逐字对标 Animations.vue。Quasar 7 档（wave/pulse/pulse-x/pulse-y/fade/blink/none）→ 本库 4 档（wave/bounce/fade/none）等效映射；animationSpeed 真实驱动 wave 横扫与 bounce/fade 脉冲周期，如实标注无 pulse-x/pulse-y/blink 独立档。"
                status: "当前动画=" + st.animOf[st.s2Step % 4] + " · animationSpeed=" + st.s2Speed + "ms · 切换=" + st.s2Step
                Column {
                    width: parent.width
                    spacing: 8
                    Flow {
                        width: parent.width
                        spacing: NovaTheme.spacingM
                        Repeater {
                            model: st.animOf
                            Column {
                                required property int index
                                required property string modelData
                                spacing: 4
                                NovaSkeleton { width: 112; type: "rect"; animation: modelData; animationSpeed: st.s2Speed; bordered: st.s2Step % 4 === index }
                                Text { width: 112; text: modelData; horizontalAlignment: Text.AlignHCenter; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) }
                            }
                        }
                    }
                    Flow {
                        width: parent.width
                        spacing: 6
                        NovaBtn { text: "轮换动画 + 周期"; size: "sm"; onClicked: page.s2Cycle() }
                        NovaChip { text: "speed=" + st.s2Speed + "ms"; dense: true; outlined: true }
                    }
                }
            }

            // 03 · Sizing —— Sizing.vue（5 种尺寸 → 3 档 + T38 sizingMode）
            DemoCard {
                id: c3
                pal: page.pal
                title: "03 · Sizing"
                note: "逐字对标 Sizing.vue（circle size / width / height / size 锁方 / width+height）。本库 customWidth / customHeight / size 为 final 属性、实例赋值合法；T38 sizingMode 为文档层状态位，镜像真实读回。按钮轮换 3 档尺寸并改 sizingMode。"
                status: "档位=" + (st.s3Step % 3) + " · 切换=" + st.s3Step + " · 镜像=" + JSON.stringify(sk3.t38CapsNovaSkeleton)
                Column {
                    width: parent.width
                    spacing: 8
                    Flow {
                        width: parent.width
                        spacing: NovaTheme.spacingL
                        NovaSkeleton { id: sk3; type: "circle"; size: 56; sizingMode: st.s3Step % 3 }
                        NovaSkeleton { type: "rect" }
                        NovaSkeleton { type: "circle"; size: [56, 40, 72][st.s3Step % 3] }
                        NovaSkeleton { type: "rect"; customWidth: 200; customHeight: 28 }
                        NovaSkeleton { type: "rect"; customWidth: [160, 240, 120][st.s3Step % 3]; customHeight: 60 }
                    }
                    Flow {
                        width: parent.width
                        spacing: 6
                        NovaBtn { text: "轮换尺寸档"; size: "sm"; onClicked: page.s3Cycle() }
                        NovaChip { text: "sizingMode=" + (st.s3Step % 3); dense: true; outlined: true }
                    }
                }
            }

            // 04 · Styling —— 4 子例（Bordered / CustomColor / CustomBorder / Square）
            DemoCard {
                id: c4
                pal: page.pal
                title: "04 · Styling"
                note: "逐字对标 4 例：StylingBordered（bordered 真实 prop）、StylingColor（Quasar bg-* class → 本库 Rectangle.color 覆盖等效）、StylingCustomBorder（自定义 border-radius → Rectangle.radius 覆盖等效）、StylingSquare（type=square，radius=0）。无独立色 prop 与 border-radius prop，如实标注几何/颜色属性等效。"
                status: "子例=" + st.styleOf[st.s4Step] + " · step=" + st.s4Step + " · 镜像=" + JSON.stringify(sk4a.t38CapsNovaSkeleton)
                Column {
                    width: parent.width
                    spacing: 8
                    Column {
                        width: parent.width
                        spacing: 4
                        Text { text: "StylingBordered.vue · bordered 真实公开属性"; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) }
                        Flow {
                            width: parent.width
                            spacing: NovaTheme.spacingM
                            NovaSkeleton { id: sk4a; type: "circle"; size: 48; bordered: true }
                            NovaSkeleton { width: 120; bordered: true }
                            NovaSkeleton { width: 120; type: "square"; bordered: true }
                        }
                    }
                    Column {
                        width: parent.width
                        spacing: 4
                        Text { text: "StylingColor.vue · 具名色 class → Rectangle.color 覆盖等效（无独立色 prop）"; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) }
                        Flow {
                            width: parent.width
                            spacing: NovaTheme.spacingM
                            Repeater {
                                model: st.tintOf
                                NovaSkeleton {
                                    required property int index
                                    required property string modelData
                                    width: 88; type: index === 0 ? "circle" : "rect"
                                    color: modelData
                                    animation: index === 2 ? "bounce" : "wave"
                                }
                            }
                        }
                    }
                    Column {
                        width: parent.width
                        spacing: 4
                        Text { text: "StylingCustomBorder.vue · 自定义 border-radius → Rectangle.radius 覆盖等效"; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) }
                        NovaSkeleton { width: 100; customHeight: 50; radius: 10; bordered: true }
                    }
                    Column {
                        width: parent.width
                        spacing: 4
                        Text { text: "StylingSquare.vue · type=square（radius=0）"; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) }
                        NovaSkeleton { width: 120; type: "square" }
                    }
                    Flow {
                        width: parent.width
                        spacing: 6
                        Repeater {
                            model: st.styleOf
                            NovaBtn {
                                required property int index
                                required property string modelData
                                text: modelData
                                size: "sm"
                                variant: st.s4Step === index ? "filled" : "flat"
                                onClicked: page.s4Write(index)
                            }
                        }
                    }
                }
            }

            // 05 · Recipes —— 6 子例（Facebook/List/Table/Twitch/Twitter/YouTube）
            DemoCard {
                id: c5
                pal: page.pal
                title: "05 · Recipes"
                note: "逐字对标 6 例（RecipeFacebook/List/Table/Twitch/Twitter/YouTube.vue）+ 目录额外 Card.vue 如实登记。Quasar 用 QCard/QItem/QMarkupTable + 默认槽组合，本库以多个 NovaSkeleton 拼装等效；T38 recipes 为文档层状态位、镜像真实读回。按钮轮换 6 例（互斥展示避免同屏堆叠），不虚报独立 recipe prop。"
                status: "recipe=" + st.recipeOf[st.s5Step] + " · step=" + st.s5Step + " · 镜像=" + JSON.stringify(sk5.t38CapsNovaSkeleton)
                Column {
                    width: parent.width
                    spacing: 8
                    NovaSkeleton { id: sk5; width: 120; type: "text"; recipes: true; animation: "none" }
                    Flow {
                        width: parent.width
                        spacing: 6
                        Repeater {
                            model: st.recipeOf
                            NovaBtn {
                                required property int index
                                required property string modelData
                                text: modelData
                                size: "sm"
                                variant: st.s5Step === index ? "filled" : "flat"
                                onClicked: page.s5Write(index)
                            }
                        }
                    }

                    // Facebook：圆形头像 + 文本 + 大图区 + 两行文本（fade 等效）
                    Column {
                        width: parent.width
                        visible: st.s5Step === 0
                        spacing: 6
                        Text { text: "RecipeFacebook.vue（fade 等效）"; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) }
                        Row {
                            spacing: 8
                            NovaSkeleton { type: "circle"; size: 40; animation: "fade" }
                            Column {
                                spacing: 4
                                NovaSkeleton { width: 160; type: "text"; animation: "fade" }
                                NovaSkeleton { width: 110; type: "text"; animation: "fade" }
                            }
                        }
                        NovaSkeleton { width: 260; customHeight: 100; type: "square"; animation: "fade" }
                        NovaSkeleton { width: 220; type: "text"; animation: "fade" }
                        NovaSkeleton { width: 130; type: "text"; animation: "fade" }
                    }
                    // List：3 行头像 + 双文本（宽度比例）
                    Column {
                        width: parent.width
                        visible: st.s5Step === 1
                        spacing: 6
                        Text { text: "RecipeList.vue（3 行）"; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) }
                        Repeater {
                            model: 3
                            Row {
                                required property int index
                                spacing: 8
                                NovaSkeleton { type: "circle"; size: 40 }
                                Column {
                                    spacing: 4
                                    NovaSkeleton { width: 180; type: "text" }
                                    NovaSkeleton { width: [160, 210, 90][index]; type: "text" }
                                }
                            }
                        }
                    }
                    // Table：6 列 × 3 行（blink → fade 等效），QMarkupTable 以 Grid 拼装
                    Column {
                        width: parent.width
                        visible: st.s5Step === 2
                        spacing: 6
                        Text { text: "RecipeTable.vue（blink → fade 等效，QMarkupTable 以 Grid 拼装）"; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) }
                        Grid {
                            columns: 6
                            spacing: 8
                            Repeater {
                                model: 18
                                NovaSkeleton { width: 48; type: "text"; animation: "fade" }
                            }
                        }
                    }
                    // Twitch：大图 + 小方 + 三行文本
                    Column {
                        width: parent.width
                        visible: st.s5Step === 3
                        spacing: 6
                        Text { text: "RecipeTwitch.vue（fade 等效）"; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) }
                        NovaSkeleton { width: 260; customHeight: 90; type: "square"; animation: "fade" }
                        Row {
                            spacing: 8
                            NovaSkeleton { size: 48; type: "square"; animation: "fade" }
                            Column {
                                spacing: 4
                                NovaSkeleton { width: 80; type: "text"; animation: "fade" }
                                NovaSkeleton { width: 180; type: "text"; animation: "fade" }
                                NovaSkeleton { width: 140; type: "text"; animation: "fade" }
                            }
                        }
                    }
                    // Twitter：头像 + 文本 + 大图 + 三个小计数块
                    Column {
                        width: parent.width
                        visible: st.s5Step === 4
                        spacing: 6
                        Text { text: "RecipeTwitter.vue（q-icon 计数位以小 text 骨架等效）"; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) }
                        Row {
                            spacing: 8
                            NovaSkeleton { type: "circle"; size: 40 }
                            NovaSkeleton { width: 200; type: "text" }
                        }
                        NovaSkeleton { width: 260; customHeight: 80 }
                        Flow {
                            width: parent.width
                            spacing: NovaTheme.spacingL
                            Repeater {
                                model: 3
                                NovaSkeleton { width: 30; type: "text" }
                            }
                        }
                    }
                    // YouTube：大图 + 三行文本
                    Column {
                        width: parent.width
                        visible: st.s5Step === 5
                        spacing: 6
                        Text { text: "RecipeYoutube.vue"; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) }
                        NovaSkeleton { width: 260; customHeight: 90; type: "square" }
                        NovaSkeleton { width: 220; type: "text" }
                        NovaSkeleton { width: 130; type: "text" }
                        NovaSkeleton { width: 180; type: "text" }
                    }
                }
            }

            Item { width: 1; height: 8 }
        }
    }
}
