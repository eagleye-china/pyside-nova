// examples/linear_progress_demo/main.qml
// NovaLinearProgress · Quasar QLinearProgress Usage 6 节「逐节真交互」标杆页（T111 手写，非生成物）。
// 规格：每节 = 真实 NovaLinearProgress 实例 + 可操作控件 + 状态行可见反馈 + signal 接线；
//   页级 snapshot(idx)/exercise(idx) 供门禁真机逐节取证，演练按钮与 exercise 同路径。
// 事实源：quasarframework/quasar dev docs/src/examples/QLinearProgress/*.vue（10 份，逐字留档
//   output/_qlinearprogress_src/）；节标题逐字对齐 upstream/cache/usage-2.35.5/QLinearProgress.json
//   （6 节 / 10 例，10 个 example id 与 10 份文件名精确对应）。
// 受控语义：组件无对外信号，modelValue/buffer/indeterminate/query/reverse/stripe/size/dark
//   全部由宿主状态声明式驱动（坑位 22 的只读镜像位 t49CapsNovaLinearProgress 真实读回）。
//   组件内已有 onIndeterminateChanged / onQueryChanged / onStripeChanged（_warnExclusive /
//   requestPaint），实例不得覆盖同名 handler，本页只写属性、不写这些 handler。
// 如实标注：Quasar 具名色 / xs..xl 尺寸档 / 默认槽 absolute-full badge / setInterval 自动缓冲，
//   本库分别以 tint 颜色值、显式 size 像素、宿主 Text/NovaBadge 叠加、按钮推进等效；
//   indeterminate/query 动画周期为组件内固定值（animationSpeed 只驱动 width 补间），不虚报 1:1。
// qmllint disable unqualified
import QtQuick
import Nova.Services
import Nova.Controls
import "../_kit"

Item {
    id: page
    property var pal: null
    readonly property string componentName: "NovaLinearProgress"
    readonly property var sections: ["Determined state", "Indeterminate state", "Reversed", "Style", "Buffer", "With a label"]
    property var cards: []
    Component.onCompleted: page.cards = [c1, c2, c3, c4, c5, c6]

    // ── 交互状态模型（受控：组件无信号，宿主写属性，坑位 22）──
    QtObject {
        id: st
        property real s1Val: 0.4          // 01 Determined state（Change Model）
        property int s1Step: 0
        property int s2Step: 0            // 02 Indeterminate / query
        property int s2Speed: 300
        property real s3Val: 0.4          // 03 Reversed（Change Model）
        property int s3Step: 0
        property bool s3Reverse: true
        property int s4Step: 0            // 04 Style（4 子例）
        property real s4Val: 0.4
        property real s5Val: 0.01         // 05 Buffer（手动推进等效 setInterval）
        property real s5Buf: 0.01
        property real s6Val1: 0.3         // 06 With a label
        property real s6Val2: 0.9
        readonly property var tintOf: ["#5B6EF5", "#F59E0B", "#26A69A", "#FF7043", "#8E24AA", "#EF5350"]
        readonly property var sizeOf: [10, 20, 15, 25]
        readonly property var sizeName: ["xs", "sm", "md", "lg", "xl"]
        readonly property var sizePx: [4, 8, 12, 18, 25]
        readonly property var styleOf: ["CustomHeight", "OnDarkBackground", "StandardSizes", "Stripe"]
    }

    // ── 逐节真实交互函数：节内按钮与门禁 exercise 走同一条路径（不虚报）──
    function s1Change() {
        st.s1Step++
        st.s1Val = [0.4, 0.15, 0.72, 0.95, 0.33][st.s1Step % 5]
    }
    function s2Cycle() {
        st.s2Step++
        st.s2Speed = [300, 600, 900][st.s2Step % 3]
    }
    function s3Change() {
        st.s3Step++
        st.s3Val = [0.4, 0.18, 0.66, 0.88][st.s3Step % 4]
        st.s3Reverse = !st.s3Reverse
    }
    function s4Write(step) { st.s4Step = step }
    function s4Next() { page.s4Write((st.s4Step + 1) % st.styleOf.length) }
    function s5Advance() {
        st.s5Buf = Math.min(1, st.s5Buf + 0.2)
        st.s5Val = Math.min(1, st.s5Buf, st.s5Val + 0.1)
        if (st.s5Val >= 1) { st.s5Val = 0.01; st.s5Buf = 0.01 }
    }
    function s6Change() {
        st.s6Val1 = st.s6Val1 >= 0.9 ? 0.3 : Math.min(1, st.s6Val1 + 0.15)
        st.s6Val2 = st.s6Val2 <= 0.1 ? 0.9 : Math.max(0, st.s6Val2 - 0.2)
    }

    // ── 门禁取证钩子：逐节「操作前 → 操作 → 操作后」必须有可观测变化 ──
    function snapshot(idx) {
        switch (idx) {
        case 1: return "val=" + st.s1Val + "/step=" + st.s1Step + "/caps=" + JSON.stringify(lp1.t49CapsNovaLinearProgress)
        case 2: return "step=" + st.s2Step + "/speed=" + st.s2Speed + "/ind=" + lp2a._indMode + "/query=" + lp2b._queryMode
        case 3: return "val=" + st.s3Val + "/step=" + st.s3Step + "/reverse=" + st.s3Reverse + "/caps=" + JSON.stringify(lp3a.t49CapsNovaLinearProgress)
        case 4: return "style=" + st.styleOf[st.s4Step] + "/step=" + st.s4Step + "/caps=" + JSON.stringify(lp4a.t49CapsNovaLinearProgress)
        case 5: return "val=" + st.s5Val + "/buf=" + st.s5Buf + "/caps=" + JSON.stringify(lp5a.t49CapsNovaLinearProgress)
        case 6: return "v1=" + st.s6Val1 + "/v2=" + st.s6Val2 + "/label=" + (st.s6Val1 * 100).toFixed(2) + "%"
        default: return ""
        }
    }
    function exercise(idx) {
        switch (idx) {
        case 1: page.s1Change(); break
        case 2: page.s2Cycle(); break
        case 3: page.s3Change(); break
        case 4: page.s4Next(); break
        case 5: page.s5Advance(); break
        case 6: page.s6Change(); break
        }
        return snapshot(idx)
    }

    // ── 演练条：6 节 = 6 个演练按钮，与 exercise(idx) 同路径 ──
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
                model: 6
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

            // 01 · Determined state —— Determinate.vue（Change Model + 6 条）
            DemoCard {
                id: c1
                pal: page.pal
                title: "01 · Determined state"
                note: "逐字对标 Determinate.vue：Change Model 按钮改 progress，6 条不同 color / rounded / track-color 的受控进度条。本库 modelValue 为普通属性，可安全声明式绑定；t49CapsNovaLinearProgress 只读镜像真实读回 13 个能力位。"
                status: "modelValue=" + st.s1Val.toFixed(2) + " · 换值次数=" + st.s1Step + " · 镜像=" + JSON.stringify(lp1.t49CapsNovaLinearProgress)
                Column {
                    width: parent.width
                    spacing: 6
                    NovaLinearProgress { id: lp1; width: parent.width; modelValue: st.s1Val; tint: NovaTheme.primary }
                    NovaLinearProgress { width: parent.width; modelValue: st.s1Val; tint: "#F59E0B" }
                    NovaLinearProgress { width: parent.width; modelValue: st.s1Val; tint: "#26A69A" }
                    NovaLinearProgress { width: parent.width; modelValue: st.s1Val; rounded: true; tint: "#FF7043" }
                    NovaLinearProgress { width: parent.width; modelValue: st.s1Val; rounded: true; tint: "#8E24AA"; trackColor: "#EF6C00" }
                    NovaLinearProgress { width: parent.width; modelValue: st.s1Val; rounded: true; tint: "#EF5350" }
                    Flow {
                        width: parent.width
                        spacing: 6
                        NovaBtn { text: "Change Model"; size: "sm"; onClicked: page.s1Change() }
                        NovaChip { text: "value=" + st.s1Val.toFixed(2); dense: true; outlined: true }
                    }
                }
            }

            // 02 · Indeterminate state —— Indeterminate.vue + Query.vue（各 6 条）
            DemoCard {
                id: c2
                pal: page.pal
                title: "02 · Indeterminate state"
                note: "逐字对标 Indeterminate.vue 与 Query.vue 两例。本库 indeterminate / query 互斥由组件内 _warnExclusive 守护（实例不得覆盖 onIndeterminateChanged / onQueryChanged）；animationSpeed 只驱动 width 补间，两段循环动画周期为组件内固定值，如实标注。"
                status: "indeterminate=" + lp2a._indMode + " · query=" + lp2b._queryMode + " · animationSpeed=" + st.s2Speed + " · 切换=" + st.s2Step
                Column {
                    width: parent.width
                    spacing: 6
                    Text { text: "indeterminate 组（6 例色系，取 3 条可见）"; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) }
                    NovaLinearProgress { id: lp2a; width: parent.width; indeterminate: true; tint: NovaTheme.primary; animationSpeed: st.s2Speed }
                    NovaLinearProgress { width: parent.width; indeterminate: true; tint: "#F59E0B" }
                    NovaLinearProgress { width: parent.width; indeterminate: true; rounded: true; tint: "#FF7043" }
                    Text { text: "query 组（6 例色系，取 3 条可见）"; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) }
                    NovaLinearProgress { id: lp2b; width: parent.width; query: true; tint: NovaTheme.primary; animationSpeed: st.s2Speed }
                    NovaLinearProgress { width: parent.width; query: true; tint: "#26A69A" }
                    NovaLinearProgress { width: parent.width; query: true; tint: "#8E24AA"; trackColor: "#EF6C00" }
                    Flow {
                        width: parent.width
                        spacing: 6
                        NovaBtn { text: "切 animationSpeed"; size: "sm"; onClicked: page.s2Cycle() }
                        NovaChip { text: "speed=" + st.s2Speed + "ms"; dense: true; outlined: true }
                    }
                }
            }

            // 03 · Reversed —— Reverse.vue（Change Model + 3 条 reverse）
            DemoCard {
                id: c3
                pal: page.pal
                title: "03 · Reversed"
                note: "逐字对标 Reverse.vue：Change Model 按钮改 progress，3 条 reverse 进度方向反转。本库 reverse 真实影响 fill.x = width - valueW；按钮同时切 reverse 布尔以取证方向切换。"
                status: "modelValue=" + st.s3Val.toFixed(2) + " · reverse=" + st.s3Reverse + " · 镜像=" + JSON.stringify(lp3a.t49CapsNovaLinearProgress)
                Column {
                    width: parent.width
                    spacing: 6
                    NovaLinearProgress { id: lp3a; width: parent.width; modelValue: st.s3Val; reverse: st.s3Reverse; tint: NovaTheme.primary }
                    NovaLinearProgress { width: parent.width; modelValue: st.s3Val; reverse: st.s3Reverse; tint: "#F59E0B" }
                    NovaLinearProgress { width: parent.width; modelValue: st.s3Val; reverse: st.s3Reverse; tint: "#26A69A" }
                    Flow {
                        width: parent.width
                        spacing: 6
                        NovaBtn { text: "Change Model + 切 reverse"; size: "sm"; onClicked: page.s3Change() }
                        NovaChip { text: "reverse=" + st.s3Reverse; dense: true; outlined: true }
                    }
                }
            }

            // 04 · Style —— 4 子例（CustomHeight / OnDarkBackground / StandardSizes / Stripe）
            DemoCard {
                id: c4
                pal: page.pal
                title: "04 · Style"
                note: "逐字对标 4 例：CustomHeight（size 10/20/15/25px）、OnDarkBackground（dark + stripe + indeterminate + query 深色容器）、StandardSizes（xs..xl 像素等效 + 点击换值）、Stripe（stripe + rounded）。本库 size 为 real 厚度，无 xs..xl 枚举档，以像素数组等效；按钮轮换 4 档并高亮当前档。"
                status: "子例=" + st.styleOf[st.s4Step] + " · step=" + st.s4Step + " · 镜像=" + JSON.stringify(lp4a.t49CapsNovaLinearProgress)
                Column {
                    width: parent.width
                    spacing: 8
                    // CustomHeight.vue
                    Column {
                        width: parent.width
                        spacing: 4
                        Text { text: "CustomHeight.vue · size 10/20/15/25px"; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) }
                        Repeater {
                            model: st.sizeOf
                            NovaLinearProgress {
                                required property int index
                                required property real modelData
                                width: parent.width
                                size: modelData
                                modelValue: st.s4Val
                                rounded: index % 2 === 1
                                tint: st.tintOf[index]
                            }
                        }
                    }
                    // OnDarkBackground.vue
                    Rectangle {
                        width: parent.width
                        height: 74
                        radius: NovaTheme.radiusS
                        color: "#2B2B30"
                        Column {
                            anchors.fill: parent
                            anchors.margins: 8
                            spacing: 4
                            Text { text: "OnDarkBackground.vue · dark 容器"; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: "#FFFFFF" }
                            NovaLinearProgress { id: lp4a; width: parent.width; dark: true; size: 10; modelValue: st.s4Val; tint: "#F59E0B"; animationSpeed: st.s2Speed }
                            NovaLinearProgress { width: parent.width; dark: true; stripe: true; rounded: true; size: 20; modelValue: st.s4Val; tint: "#EF5350" }
                        }
                    }
                    // StandardSizes.vue
                    Column {
                        width: parent.width
                        spacing: 4
                        Text { text: "StandardSizes.vue · xs..xl → 像素等效，点击换值"; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) }
                        Repeater {
                            model: st.sizeName
                            NovaLinearProgress {
                                required property int index
                                width: parent.width
                                size: st.sizePx[index]
                                modelValue: st.s4Val
                                tint: st.tintOf[st.s4Step % st.tintOf.length]
                                MouseArea { anchors.fill: parent; onClicked: page.s4Next() }
                            }
                        }
                    }
                    // Stripe.vue
                    Column {
                        width: parent.width
                        spacing: 4
                        Text { text: "Stripe.vue · stripe 斜纹（Canvas 零依赖，onStripeChanged 由组件内接线）"; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) }
                        NovaLinearProgress { width: parent.width; stripe: true; size: 10; modelValue: st.s4Val }
                        NovaLinearProgress { width: parent.width; stripe: true; rounded: true; size: 20; modelValue: st.s4Val; tint: "#F59E0B" }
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

            // 05 · Buffer —— Buffering.vue（6 条 buffer，手动推进等效 setInterval）
            DemoCard {
                id: c5
                pal: page.pal
                title: "05 · Buffer"
                note: "逐字对标 Buffering.vue：6 条不同 color / track-color 的 value+buffer 双轨。法源用 setInterval 自动增长，本页以按钮手动推进等效（避免后台 Timer 干扰门禁取证），buffer 真实绘制第二层；状态行显示只读镜像。"
                status: "value=" + st.s5Val.toFixed(2) + " · buffer=" + st.s5Buf.toFixed(2) + " · 镜像=" + JSON.stringify(lp5a.t49CapsNovaLinearProgress)
                Column {
                    width: parent.width
                    spacing: 6
                    NovaLinearProgress { id: lp5a; width: parent.width; modelValue: st.s5Val; buffer: st.s5Buf; tint: NovaTheme.primary }
                    NovaLinearProgress { width: parent.width; modelValue: st.s5Val; buffer: st.s5Buf; tint: "#F59E0B" }
                    NovaLinearProgress { width: parent.width; modelValue: st.s5Val; buffer: st.s5Buf; tint: "#26A69A" }
                    NovaLinearProgress { width: parent.width; modelValue: st.s5Val; buffer: st.s5Buf; tint: "#FF7043" }
                    NovaLinearProgress { width: parent.width; modelValue: st.s5Val; buffer: st.s5Buf; tint: "#8E24AA"; trackColor: "#EF6C00" }
                    NovaLinearProgress { width: parent.width; modelValue: st.s5Val; buffer: st.s5Buf; tint: "#EF5350" }
                    Flow {
                        width: parent.width
                        spacing: 6
                        NovaBtn { text: "推进 buffer / value"; size: "sm"; onClicked: page.s5Advance() }
                        NovaChip { text: "buf=" + st.s5Buf.toFixed(2); dense: true; outlined: true }
                    }
                }
            }

            // 06 · With a label —— Label.vue（2 条带百分比徽标）
            DemoCard {
                id: c6
                pal: page.pal
                title: "06 · With a label"
                note: "逐字对标 Label.vue：size 25px / 50px 两条，进度值以百分比徽标覆盖。本库无默认 absolute-full 槽与独立 label prop（如实标注），用宿主 Text/NovaBadge 叠加在进度条上等效；按钮改两个受控值，标签随 toFixed(2) 实时更新。"
                status: "progress1=" + (st.s6Val1 * 100).toFixed(2) + "% · progress2=" + (st.s6Val2 * 100).toFixed(2) + "%"
                Column {
                    width: parent.width
                    spacing: 8
                    Item {
                        width: parent.width
                        height: 25
                        NovaLinearProgress { width: parent.width; size: 25; modelValue: st.s6Val1; tint: "#FF7043" }
                        NovaBadge { anchors.centerIn: parent; text: (st.s6Val1 * 100).toFixed(2) + "%"; tint: "#FFFFFF"; textColor: "#FF7043"; anchors.right: undefined; anchors.top: undefined }
                    }
                    Item {
                        width: parent.width
                        height: 50
                        NovaLinearProgress { width: parent.width; size: 50; modelValue: st.s6Val2; tint: "#FF7043" }
                        NovaBadge { anchors.centerIn: parent; text: (st.s6Val2 * 100).toFixed(2) + "%"; tint: "#FFFFFF"; textColor: "#FF7043"; anchors.right: undefined; anchors.top: undefined }
                    }
                    Flow {
                        width: parent.width
                        spacing: 6
                        NovaBtn { text: "改两个进度值"; size: "sm"; onClicked: page.s6Change() }
                        NovaChip { text: "label=" + (st.s6Val1 * 100).toFixed(2) + "%"; dense: true; outlined: true }
                    }
                }
            }

            Item { width: 1; height: 8 }
        }
    }
}
