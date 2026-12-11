// examples/skeleton_demo/main.qml
// NovaSkeleton · Usage 页：1:1 对标 Quasar QSkeleton Usage 的 5 节（Predefined types → Recipes）。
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
    readonly property string componentName: "NovaSkeleton"
    readonly property var sections: ["Predefined types", "Animations", "Sizing", "Styling", "Recipes"]
    property var cards: []

    Component.onCompleted:
        page.cards = [c1, c2, c3, c4, c5]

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
                title: "01 · Predefined types"
                note: "Quasar QSkeleton Predefined types → 本库 type 六型（rect / text / circle / square / badge / tag）+ T38 predefinedTypes DOC_NOTE 位（Quasar 为说明性用法，如实标注、不虚报复刻）。"
                status: "六型真实驱动几何；predefinedTypes 为文档层状态位"
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingM
                    Repeater {
                        model: ["rect", "text", "circle", "square", "badge", "tag"]
                        delegate: Column {
                            id: skCol
                            required property string modelData
                            width: 128
                            spacing: 4
                            NovaSkeleton { type: skCol.modelData; anchors.horizontalCenter: parent.horizontalCenter }
                            Text { width: 128; text: skCol.modelData; horizontalAlignment: Text.AlignHCenter; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: page.pal ? page.pal.textMuted : NovaTheme.textMuted }
                        }
                    }
                }
            }

            DemoCard {
                id: c2
                pal: page.pal
                title: "02 · Animations"
                note: "Quasar QSkeleton Animations → 本库 animation 四档（wave / bounce / fade / none）+ animationSpeed 周期毫秒；Canvas 零依赖逐帧，如实对标。"
                status: "四档动画 + animationSpeed 可配置，Timer / Canvas 真驱动"
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingM
                    Repeater {
                        model: ["wave", "bounce", "fade", "none"]
                        delegate: Column {
                            id: anCol
                            required property string modelData
                            width: 128
                            spacing: 4
                            NovaSkeleton { width: 112; type: "rect"; animation: anCol.modelData; animationSpeed: 1200 }
                            Text { width: 128; text: anCol.modelData; horizontalAlignment: Text.AlignHCenter; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: page.pal ? page.pal.textMuted : NovaTheme.textMuted }
                        }
                    }
                }
            }

            DemoCard {
                id: c3
                pal: page.pal
                title: "03 · Sizing"
                note: "Quasar QSkeleton Sizing → 本库 customWidth / customHeight / size（同时锁宽高）+ T38 sizingMode DOC_NOTE 位（Quasar 为说明性用法，如实标注）。"
                status: "尺寸三档：240×52 默认 / size 锁方 / customWidth + customHeight"
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingL
                    NovaSkeleton { type: "rect" }
                    NovaSkeleton { type: "circle"; size: 56 }
                    NovaSkeleton { type: "rect"; customWidth: 320; customHeight: 28 }
                }
            }

            DemoCard {
                id: c4
                pal: page.pal
                title: "04 · Styling"
                note: "Quasar QSkeleton Styling → 本库 bordered / animation / type 组合；颜色取 NovaTheme 表面组（随三象档切换），无独立色 prop，如实标注。"
                status: "bordered 两例 + 组合形态，颜色由库令牌统一管理"
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingL
                    NovaSkeleton { type: "rect"; bordered: true }
                    NovaSkeleton { type: "circle"; size: 64; bordered: true }
                    NovaSkeleton { type: "text"; animation: "fade"; bordered: true }
                    NovaSkeleton { type: "tag"; animation: "none" }
                }
            }

            DemoCard {
                id: c5
                pal: page.pal
                title: "05 · Recipes"
                note: "Quasar QSkeleton Recipes → 本库 T38 recipes DOC_NOTE 位（状态镜像可观测）；Quasar 的组合示例由宿主用多个 NovaSkeleton 拼装，如实标注、不虚报独立 recipe prop。"
                status: "recipes 镜像：" + JSON.stringify(recipeSk.t38CapsNovaSkeleton)
                Column {
                    width: parent.width
                    spacing: 8
                    NovaSkeleton { id: recipeSk; type: "circle"; size: 48; recipes: true }
                    NovaSkeleton { width: 260; type: "text"; animation: "wave" }
                    NovaSkeleton { width: 200; type: "text"; animation: "wave" }
                    NovaSkeleton { width: 140; type: "tag"; animation: "bounce" }
                }
            }

            Item { width: 1; height: 8 }
        }
    }
}
