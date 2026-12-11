// examples/circular_progress_demo/main.qml
// NovaCircularProgress · Usage 页：1:1 对标 Quasar QCircularProgress Usage 的 1 节（Usage → Usage）。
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
    readonly property string componentName: "NovaCircularProgress"
    readonly property var sections: ["Usage"]
    property var cards: []

    Component.onCompleted:
        page.cards = [c1]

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
                title: "01 · Usage"
                note: "Quasar QCircularProgress Usage → 本库同名组件：modelValue / min / max / size / tint / thickness / showValue / indeterminate / reverse / angle，Canvas 零依赖弧绘制，中心值或自定义内容槽。"
                status: "8 例：定值 / 中心值 / 小尺寸 / 自定义色 / indeterminate / reverse / 细环 / 大尺寸"
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingL
                    NovaCircularProgress { modelValue: 35; showValue: true; tint: page.pal ? page.pal.primary : NovaTheme.primary }
                    NovaCircularProgress { modelValue: 72; showValue: true; tint: page.pal ? page.pal.secondary : "#26A69A" }
                    NovaCircularProgress { modelValue: 50; size: 64; thickness: 6; tint: page.pal ? page.pal.accent : "#FF7043" }
                    NovaCircularProgress { modelValue: 90; size: 120; thickness: 12; showValue: true; tint: page.pal ? page.pal.positive : "#22C55E" }
                    NovaCircularProgress { indeterminate: true; tint: page.pal ? page.pal.info : "#38BDF8" }
                    NovaCircularProgress { modelValue: 45; reverse: true; showValue: true }
                    NovaCircularProgress { modelValue: 60; min: 20; max: 80; showValue: true; tint: page.pal ? page.pal.warning : "#F59E0B" }
                    NovaCircularProgress { modelValue: 25; showValue: true; fontSize: 18; rounded: true; tint: page.pal ? page.pal.negative : "#EF4444" }
                }
            }

            Item { width: 1; height: 8 }
        }
    }
}
