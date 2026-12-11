// examples/badge_demo/main.qml
// NovaBadge · Usage 页：1:1 对标 Quasar QBadge Usage 的 1 节（Usage → Usage）。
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
    readonly property string componentName: "NovaBadge"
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
                note: "Quasar QBadge Usage → 本库 NovaBadge：text / tint / textColor / offsetX / offsetY / floating / dot（text 空即红点）。作为子项挂载到任意 Item，角标不受按钮波纹裁剪。"
                status: "dot 为只读派生（text === \"\"）；floating 与 offsetX / offsetY 可配置可观测"
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingL
                    NovaBtn { text: "收件箱"; NovaBadge { text: "4"; floating: true } }
                    NovaBtn { text: "红点"; variant: "outlined"; NovaBadge { floating: true; tint: "#EF4444" } }
                    NovaBtn { text: "自定义色"; variant: "flat"; NovaBadge { text: "9"; tint: page.pal ? page.pal.secondary : "#26A69A"; textColor: "#FFFFFF" } }
                    NovaBtn { text: "偏移"; variant: "flat"; NovaBadge { text: "+"; offsetX: 8; offsetY: 8; tint: page.pal ? page.pal.accent : "#FF7043" } }
                    NovaChip { text: "独立徽标"; outlined: true; dense: true; NovaBadge { text: "12" } }
                }
            }

            Item { width: 1; height: 8 }
        }
    }
}
