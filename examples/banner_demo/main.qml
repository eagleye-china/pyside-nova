// examples/banner_demo/main.qml
// NovaBanner · Usage 页：1:1 对标 Quasar QBanner Usage 的 1 节（Usage → Usage）。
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
    readonly property string componentName: "NovaBanner"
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
                note: "Quasar QBanner Usage → 本库 NovaBanner：default 槽正文 + avatar / action 命名槽、inlineActions 同行、dense / rounded / tint。槽用 property alias 到 data，单对象直赋即可。"
                status: "5 种形态：默认 / avatar 槽 / action 槽 / inlineActions / dense+rounded"
                Column {
                    width: parent.width
                    spacing: 10
                    NovaBanner {
                        width: parent.width
                        Text { text: "默认横幅 · default 槽"; color: NovaTheme.textColor; font.pixelSize: NovaTheme.fontS; font.family: NovaTheme.fontFamily }
                    }
                    NovaBanner {
                        width: parent.width
                        tint: page.pal ? page.pal.surfaceAlt : NovaTheme.surfaceAlt
                        avatar: NovaAvatar { text: "N"; size: 32 }
                        Text { text: "带头像槽 · avatar"; color: NovaTheme.textColor; font.pixelSize: NovaTheme.fontS; font.family: NovaTheme.fontFamily }
                    }
                    NovaBanner {
                        width: parent.width
                        action: NovaBtn { text: "关闭"; variant: "flat"; size: "sm" }
                        Text { text: "带动作槽 · action"; color: NovaTheme.textColor; font.pixelSize: NovaTheme.fontS; font.family: NovaTheme.fontFamily }
                    }
                    NovaBanner {
                        width: parent.width
                        inlineActions: true
                        rounded: true
                        action: NovaBtn { text: "了解"; variant: "flat"; size: "sm" }
                        Text { text: "inlineActions · rounded"; color: NovaTheme.textColor; font.pixelSize: NovaTheme.fontS; font.family: NovaTheme.fontFamily }
                    }
                    NovaBanner {
                        width: parent.width
                        dense: true
                        tint: page.pal ? page.pal.info : "#38BDF8"
                        Text { text: "dense + tint"; color: NovaTheme.textColor; font.pixelSize: NovaTheme.fontS; font.family: NovaTheme.fontFamily }
                    }
                }
            }

            Item { width: 1; height: 8 }
        }
    }
}
