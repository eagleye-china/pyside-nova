// examples/chip_demo/main.qml
// NovaChip · Usage 页：1:1 对标 Quasar QChip Usage 的 1 节（Usage → Usage）。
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
    readonly property string componentName: "NovaChip"
    readonly property var sections: ["Usage"]
    property var cards: []
    property int clicks: 0
    property int removed: 0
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
                note: "Quasar QChip Usage → 本库 NovaChip：filled / outlined / tinted 三态、selected / clickable / removable / dense / icon / tint。点击与移除均只发信号，由宿主写回状态（如实标注 CAPABILITY 镜像，不虚报）。"
                status: "点击计数：" + page.clicks + " · 移除计数：" + page.removed
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingM
                    NovaChip { text: "默认"; dense: true }
                    NovaChip { text: "Filled"; filled: true; dense: true }
                    NovaChip { text: "Outlined"; outlined: true; dense: true }
                    NovaChip { text: "Selected"; selected: true; dense: true; tint: page.pal ? page.pal.secondary : NovaTheme.secondary }
                    NovaChip { text: "可点击"; clickable: true; dense: true; onClicked: page.clicks++ }
                    NovaChip { text: "可移除"; removable: true; dense: true; onRemoved: page.removed++ }
                    NovaChip { text: "禁用"; disable: true; dense: true }
                    NovaChip { icon: "★"; text: "带图标"; dense: true }
                    NovaChip { text: "自定义色"; outlined: true; dense: true; tint: page.pal ? page.pal.accent : "#FF7043" }
                }
            }

            Item { width: 1; height: 8 }
        }
    }
}
