// examples/bar_demo/main.qml
// NovaBar · Usage 页：1:1 对标 Quasar QBar Usage 的 3 节（Styling → Frameless Electron Window）。
// 页根是 Item（由 examples/gallery/usage_host.qml 的 Loader 装载），三象色板由宿主经 pal 注入；
// 卡片数 / sections 由 scripts/verify_usage_gallery.py 与 Usage 缓存硬比对。
// 槽口径：NovaBar 的 default 槽挂在 bodySlot（width/height = childrenRect），
// 槽内容必须自定宽高、不得 anchors.fill / verticalCenter 依赖父 height，否则触发
// NovaBar.qml:42 height 的 binding loop。如实标注 T38 CAPABILITY 位是状态镜像、非视觉复刻。
// qmllint disable unqualified
import QtQuick
import Nova.Services
import Nova.Controls
import "../_kit"

Item {
    id: page
    property var pal: null
    readonly property string componentName: "NovaBar"
    readonly property var sections: ["Styling", "With other components", "Frameless Electron Window"]
    property var cards: []
    Component.onCompleted: page.cards = [c1, c2, c3]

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
                title: "01 · Styling"
                note: "Quasar QBar Styling → 本库 NovaBar：dense / tint / fg（primary 系底色自动反转为 textOnPrimary），default 槽放任意子项；槽内容自定几何，不依赖父 height（避免 binding loop）。"
                status: "3 档：默认 32px / dense 24px / tint 自定义；fg 为只读派生"
                Column {
                    width: parent.width
                    spacing: 10
                    NovaBar {
                        width: parent.width
                        Text { text: "NovaBar · 默认"; color: NovaTheme.textOnPrimary; font.pixelSize: NovaTheme.fontS; font.family: NovaTheme.fontFamily }
                    }
                    NovaBar {
                        width: parent.width
                        dense: true
                        Text { text: "dense"; color: NovaTheme.textOnPrimary; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily }
                    }
                    NovaBar {
                        width: parent.width
                        tint: page.pal ? page.pal.secondary : "#26A69A"
                        Text { text: "自定义 tint"; color: NovaTheme.textOnPrimary; font.pixelSize: NovaTheme.fontS; font.family: NovaTheme.fontFamily }
                    }
                }
            }

            DemoCard {
                id: c2
                pal: page.pal
                title: "02 · With other components"
                note: "Quasar QBar With other components → 本库 T38 components CAPABILITY 位（t38CapsNovaBar 状态镜像可观测）；真实组合由 default 槽放 NovaBtn / NovaChip / NovaSpace，如实标注能力位非视觉复刻。"
                status: "components 镜像：" + JSON.stringify(barCap.t38CapsNovaBar)
                NovaBar {
                    id: barCap
                    width: parent.width
                    components: true
                    Row {
                        width: 680
                        height: 28
                        spacing: NovaTheme.spacingM
                        NovaBtn { text: "按钮"; variant: "flat"; size: "sm" }
                        NovaChip { text: "徽标"; dense: true }
                        NovaSpace { height: 1 }
                        NovaBtn { icon: "☰"; variant: "flat"; size: "sm"; a11yLabel: "菜单" }
                    }
                }
            }

            DemoCard {
                id: c3
                pal: page.pal
                title: "03 · Frameless Electron Window"
                note: "Quasar QBar Frameless Electron Window 属 INTEGRATION：Qt Quick 无 Electron 无边框窗口拖拽，本页以 NovaBar 顶栏 + 宿主 Row 示意，如实标注、不虚报复刻。"
                status: "顶栏组件真身可复用；无边框窗口集成由宿主接线"
                Column {
                    width: parent.width
                    spacing: 8
                    NovaBar {
                        width: parent.width
                        tint: page.pal ? page.pal.surfaceAlt : NovaTheme.surfaceAlt
                        Row {
                            width: 680
                            height: 28
                            spacing: NovaTheme.spacingM
                            Text { text: "Frameless 顶栏（示意）"; color: NovaTheme.textColor; font.pixelSize: NovaTheme.fontS; font.family: NovaTheme.fontFamily }
                            NovaSpace { height: 1 }
                            NovaBtn { text: "—"; variant: "flat"; size: "sm"; a11yLabel: "最小化" }
                            NovaBtn { text: "×"; variant: "flat"; size: "sm"; a11yLabel: "关闭" }
                        }
                    }
                    Text {
                        width: parent.width
                        text: "INTEGRATION：窗口拖拽 / 系统按钮由宿主实现，QML 侧只贡献顶栏外观"
                        font.pixelSize: NovaTheme.fontXS
                        font.family: NovaTheme.fontFamily
                        color: page.pal ? page.pal.textMuted : NovaTheme.textMuted
                        wrapMode: Text.WordWrap
                    }
                }
            }

            Item { width: 1; height: 8 }
        }
    }
}
