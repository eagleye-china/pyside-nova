// examples/linear_progress_demo/main.qml
// NovaLinearProgress · Usage 页：1:1 对标 Quasar QLinearProgress Usage 的 6 节（Determined state → With a label）。
// 页根是 Item（由 examples/gallery/usage_host.qml 的 Loader 装载），三象色板由宿主经 pal 注入；
// 卡片数 / sections 由 scripts/verify_usage_gallery.py 与 Usage 缓存硬比对。
// 如实口径：DOC_NOTE / CAPABILITY / INTEGRATION 位是可配置可观测的状态镜像，不是视觉复刻。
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
    property real prog: 0.25
    Component.onCompleted:
        page.cards = [c1, c2, c3, c4, c5, c6]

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
            DemoCard {
                id: c1
                pal: page.pal
                title: "01 · Determined state"
                note: "Quasar QLinearProgress Determined state → 本库 modelValue / size / tint / trackColor；受控值由宿主状态驱动。"
                status: "modelValue=" + page.prog
                Column {
                    width: parent.width
                    spacing: 10
                    NovaLinearProgress { width: parent.width; modelValue: page.prog; tint: page.pal ? page.pal.primary : NovaTheme.primary }
                    NovaLinearProgress { width: parent.width; modelValue: 0.72; tint: page.pal ? page.pal.secondary : "#26A69A" }
                    Flow {
                        width: parent.width
                        spacing: NovaTheme.spacingS
                        NovaBtn { text: "+0.1"; size: "sm"; onClicked: page.prog = Math.min(1, page.prog + 0.1) }
                        NovaBtn { text: "重置"; variant: "flat"; size: "sm"; onClicked: page.prog = 0.25 }
                    }
                }
            }

            DemoCard {
                id: c2
                pal: page.pal
                title: "02 · Indeterminate state"
                note: "Quasar QLinearProgress Indeterminate state → 本库 indeterminate / query 双态（互斥由 _warnExclusive 守护），animationSpeed 可配置。"
                status: "indeterminate 与 query 两态；animationSpeed 真实驱动周期"
                Column {
                    width: parent.width
                    spacing: 10
                    NovaLinearProgress { width: parent.width; indeterminate: true; tint: page.pal ? page.pal.info : "#38BDF8" }
                    NovaLinearProgress { width: parent.width; query: true; tint: page.pal ? page.pal.warning : "#F59E0B" }
                    NovaLinearProgress { width: parent.width; indeterminate: true; animationSpeed: 800; tint: page.pal ? page.pal.accent : "#FF7043" }
                }
            }

            DemoCard {
                id: c3
                pal: page.pal
                title: "03 · Reversed"
                note: "Quasar QLinearProgress Reversed → 本库 reverse（进度方向反转）+ dark（暗底）；如实对标，无组件级独立主题 prop、由库令牌承载。"
                status: "reverse 两例 + dark 一例，均真实影响绘制"
                Column {
                    width: parent.width
                    spacing: 10
                    NovaLinearProgress { width: parent.width; modelValue: 0.6; reverse: true }
                    NovaLinearProgress { width: parent.width; modelValue: 0.6; reverse: true; tint: page.pal ? page.pal.positive : "#22C55E" }
                    NovaLinearProgress { width: parent.width; modelValue: 0.4; dark: true; tint: NovaTheme.primary }
                }
            }

            DemoCard {
                id: c4
                pal: page.pal
                title: "04 · Style"
                note: "Quasar QLinearProgress Style → 本库 size / stripe / rounded / instantFeedback / trackColor / tint 组合，如实对标。"
                status: "Style 四例：粗条 / 条纹 / 圆角 / 自定义轨道色"
                Column {
                    width: parent.width
                    spacing: 10
                    NovaLinearProgress { width: parent.width; modelValue: 0.55; size: 16; tint: page.pal ? page.pal.primary : NovaTheme.primary }
                    NovaLinearProgress { width: parent.width; modelValue: 0.55; stripe: true; tint: page.pal ? page.pal.secondary : "#26A69A" }
                    NovaLinearProgress { width: parent.width; modelValue: 0.55; rounded: true; tint: page.pal ? page.pal.accent : "#FF7043" }
                    NovaLinearProgress { width: parent.width; modelValue: 0.55; trackColor: page.pal ? page.pal.surfaceAlt : NovaTheme.surfaceAlt; tint: page.pal ? page.pal.negative : "#EF4444" }
                }
            }

            DemoCard {
                id: c5
                pal: page.pal
                title: "05 · Buffer"
                note: "Quasar QLinearProgress Buffer → 本库 buffer（缓冲值）+ modelValue 双层绘制，如实对标。"
                status: "buffer 两例：0.8 / 0.5，与 modelValue 双层可见"
                Column {
                    width: parent.width
                    spacing: 10
                    NovaLinearProgress { width: parent.width; modelValue: 0.35; buffer: 0.8; tint: page.pal ? page.pal.info : "#38BDF8" }
                    NovaLinearProgress { width: parent.width; modelValue: 0.35; buffer: 0.5; stripe: true; tint: page.pal ? page.pal.warning : "#F59E0B" }
                }
            }

            DemoCard {
                id: c6
                pal: page.pal
                title: "06 · With a label"
                note: "Quasar QLinearProgress With a label → 本库无独立 label prop（如实标注）；标签由宿主 Text 叠加，进度值取受控 modelValue。"
                status: "标签值：" + Math.round(page.prog * 100) + "%（宿主接线）"
                Column {
                    width: parent.width
                    spacing: 6
                    Text { text: "下载进度 " + Math.round(page.prog * 100) + "%"; font.pixelSize: NovaTheme.fontS; font.family: NovaTheme.fontFamily; color: page.pal ? page.pal.textColor : NovaTheme.textColor }
                    NovaLinearProgress { width: parent.width; modelValue: page.prog; tint: page.pal ? page.pal.positive : "#22C55E" }
                }
            }

            Item { width: 1; height: 8 }
        }
    }
}
