// examples/separator_demo/main.qml
// NovaSeparator · Usage 页：1:1 对标 Quasar QSeparator Usage 的 1 节（Usage → Usage）。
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
    readonly property string componentName: "NovaSeparator"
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
                note: "Quasar QSeparator Usage → 本库 NovaSeparator：vertical 走向、spaced 两端留白、size 厚度、color 取自宿主色板；CARF Robustness 对 size 非法入参钳制到非负。"
                status: "4 例：水平 / spaced / 加粗 / 垂直；厚度恒非负"
                Column {
                    width: parent.width
                    spacing: 10
                    Text { text: "上方文本"; color: page.pal ? page.pal.textColor : NovaTheme.textColor; font.pixelSize: NovaTheme.fontS; font.family: NovaTheme.fontFamily }
                    NovaSeparator { width: parent.width }
                    Text { text: "spaced 分隔"; color: page.pal ? page.pal.textColor : NovaTheme.textColor; font.pixelSize: NovaTheme.fontS; font.family: NovaTheme.fontFamily }
                    NovaSeparator { width: parent.width; spaced: true }
                    Text { text: "加粗 3px"; color: page.pal ? page.pal.textColor : NovaTheme.textColor; font.pixelSize: NovaTheme.fontS; font.family: NovaTheme.fontFamily }
                    NovaSeparator { width: parent.width; size: 3; color: page.pal ? page.pal.primary : NovaTheme.primary }
                    Row {
                        width: parent.width
                        height: 40
                        spacing: NovaTheme.spacingM
                        Text { text: "左"; color: page.pal ? page.pal.textColor : NovaTheme.textColor; font.pixelSize: NovaTheme.fontS; font.family: NovaTheme.fontFamily }
                        NovaSeparator { vertical: true; height: 40 }
                        Text { text: "右 · vertical"; color: page.pal ? page.pal.textColor : NovaTheme.textColor; font.pixelSize: NovaTheme.fontS; font.family: NovaTheme.fontFamily }
                    }
                }
            }

            Item { width: 1; height: 8 }
        }
    }
}
