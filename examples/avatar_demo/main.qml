// examples/avatar_demo/main.qml
// NovaAvatar · Usage 页：1:1 对标 Quasar QAvatar Usage 的 1 节（Usage → Usage）。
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
    readonly property string componentName: "NovaAvatar"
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
                note: "Quasar QAvatar Usage → 本库 NovaAvatar：text 哈希自动配色（autoColor）/ source 图片 / square 圆角方形 / size 直径 / tint / textColor。离线自足，图片通道须宿主提供真实 URL（如实标注）。"
                status: "autoColor 与 square / size 均为真实公开属性，随三象色板档切换 tint"
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingM
                    Repeater {
                        model: ["小诺", "Nova", "A", "易", "Q"]
                        delegate: NovaAvatar {
                            id: av
                            required property string modelData
                            text: av.modelData
                            size: 48
                        }
                    }
                    NovaAvatar { text: "方"; square: true; size: 48; tint: page.pal ? page.pal.secondary : "#26A69A"; textColor: "#FFFFFF" }
                    NovaAvatar { text: "大"; size: 64; tint: page.pal ? page.pal.accent : "#FF7043"; textColor: "#FFFFFF" }
                    NovaAvatar { text: "小"; size: 28 }
                }
            }

            Item { width: 1; height: 8 }
        }
    }
}
