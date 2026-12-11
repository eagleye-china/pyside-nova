// examples/spinner_demo/main.qml
// NovaSpinner · Usage 页：1:1 对标 Quasar QSpinner Usage 的 1 节（Usage → Usage）。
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
    readonly property string componentName: "NovaSpinner"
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
                note: "Quasar QSpinner Usage → 本库 NovaSpinner：variant 8 档、size / tint / thickness / phase（12fps Canvas 相位驱动，零外部资源）。variant 全集 23 档在组件 _variants 中登记。"
                status: "5 例：ring / dots / hourglass / gears / 自定义 size+tint；phase 由 Timer 真实推进"
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingL
                    Repeater {
                        model: ["ring", "ball", "dots", "hourglass", "gears"]
                        delegate: Column {
                            id: spCol
                            required property string modelData
                            width: 96
                            spacing: 4
                            NovaSpinner { anchors.horizontalCenter: parent.horizontalCenter; variant: spCol.modelData; size: 42; tint: page.pal ? page.pal.primary : NovaTheme.primary }
                            Text { width: 96; text: spCol.modelData; horizontalAlignment: Text.AlignHCenter; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: page.pal ? page.pal.textMuted : NovaTheme.textMuted }
                        }
                    }
                    NovaSpinner { variant: "ring"; size: 60; thickness: 8; tint: page.pal ? page.pal.accent : "#FF7043" }
                    NovaSpinner { variant: "grid"; size: 42; tint: page.pal ? page.pal.secondary : "#26A69A" }
                }
            }

            Item { width: 1; height: 8 }
        }
    }
}
