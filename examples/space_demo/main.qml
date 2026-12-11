// examples/space_demo/main.qml
// NovaSpace · Usage 页：1:1 对标 Quasar QSpace Usage 的 1 节（Usage → Usage）。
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
    readonly property string componentName: "NovaSpace"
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
                note: "Quasar QSpace Usage → 本库 NovaSpace（零公开属性的弹性占位）：在 Row / 布局容器中吃满剩余空间，把后续子项推到对侧。Qt Quick 侧由容器宽度分配决定，如实标注、不虚报独立 props。"
                status: "1 例：NovaSpace 把右侧按钮推到行尾；组件零公开成员"
                Column {
                    width: parent.width
                    spacing: 10
                    Rectangle {
                        width: parent.width
                        height: 48
                        radius: NovaTheme.radiusS
                        color: page.pal ? page.pal.surfaceAlt : NovaTheme.surfaceAlt
                        border.width: 1
                        border.color: page.pal ? page.pal.outline : NovaTheme.outline
                        Row {
                            anchors.fill: parent
                            anchors.margins: 8
                            spacing: NovaTheme.spacingM
                            NovaChip { text: "左"; dense: true; anchors.verticalCenter: parent.verticalCenter }
                            NovaSpace { height: 1 }
                            NovaBtn { text: "被推到右侧"; size: "sm"; anchors.verticalCenter: parent.verticalCenter }
                        }
                    }
                    Text { text: "NovaSpace 无公开属性，只靠布局容器分配剩余宽度"; font.pixelSize: NovaTheme.fontS; font.family: NovaTheme.fontFamily; color: page.pal ? page.pal.textMuted : NovaTheme.textMuted }
                }
            }

            Item { width: 1; height: 8 }
        }
    }
}
