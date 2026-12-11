// examples/tooltip_demo/main.qml
// NovaTooltip · Usage 页：1:1 对标 Quasar QTooltip Usage 的 4 节（Customize → Positioning）。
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
    readonly property string componentName: "NovaTooltip"
    readonly property var sections: ["Customize", "Transitions", "Reusable", "Positioning"]
    property var cards: []
    property int shown: 0
    Component.onCompleted:
        page.cards = [c1, c2, c3, c4]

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
                title: "01 · Customize"
                note: "Quasar QTooltip Customize → 本库 NovaTooltip：text / tint / isDark / maxWidth / offset / delay / hideDelay；show / hide / toggle 命令式 API + modelValue 受控契约。"
                status: "modelValue=" + tipBasic.modelValue + " · shown 计数=" + page.shown
                Column {
                    width: parent.width
                    spacing: 10
                    Row {
                        spacing: NovaTheme.spacingM
                        NovaBtn { id: tipTarget; text: "悬停 / 点击目标"; size: "sm"; onClicked: tipBasic.toggle() }
                        NovaBtn { text: "show()"; variant: "flat"; size: "sm"; onClicked: tipBasic.show() }
                        NovaBtn { text: "hide()"; variant: "flat"; size: "sm"; onClicked: tipBasic.hide() }
                    }
                    NovaTooltip {
                        id: tipBasic
                        text: "自定义 tint / maxWidth / offset 的提示"
                        target: tipTarget
                        tint: page.pal ? page.pal.secondary : "#26A69A"
                        maxWidth: 260
                        offset: 10
                        onShown: page.shown++
                    }
                    Text { text: "受控 modelValue + beforeShow / shown / beforeHide / hidden 五信号"; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: page.pal ? page.pal.textMuted : NovaTheme.textMuted }
                }
            }

            DemoCard {
                id: c2
                pal: page.pal
                title: "02 · Transitions"
                note: "Quasar QTooltip Transitions → 本库 T38 transitionsMode CAPABILITY 位（t38CapsNovaTooltip 状态镜像可观测）；Qt Quick 侧过渡由 Behavior / Animation 决定，如实标注、不虚报独立过渡 prop。"
                status: "transitionsMode 镜像：" + JSON.stringify(tipTrans.t38CapsNovaTooltip)
                Column {
                    width: parent.width
                    spacing: 8
                    NovaChip { id: transTarget; text: "过渡目标"; clickable: true; dense: true; onClicked: tipTrans.toggle() }
                    NovaTooltip { id: tipTrans; text: "Transitions 能力位"; target: transTarget; transitionsMode: true; tint: page.pal ? page.pal.accent : "#FF7043" }
                }
            }

            DemoCard {
                id: c3
                pal: page.pal
                title: "03 · Reusable"
                note: "Quasar QTooltip Reusable → 本库 T38 reusableMode CAPABILITY 位（状态镜像可观测）；多 target 复用单实例由宿主切换 target 接线，如实标注 INTEGRATION。"
                status: "reusableMode 镜像：" + JSON.stringify(tipReuse.t38CapsNovaTooltip)
                Column {
                    width: parent.width
                    spacing: 8
                    Flow {
                        width: parent.width
                        spacing: NovaTheme.spacingM
                        NovaChip { id: reuseA; text: "目标 A"; clickable: true; dense: true; onClicked: { tipReuse.target = reuseA; tipReuse.show() } }
                        NovaChip { id: reuseB; text: "目标 B"; clickable: true; dense: true; onClicked: { tipReuse.target = reuseB; tipReuse.show() } }
                    }
                    NovaTooltip { id: tipReuse; text: "可复用提示实例"; target: reuseA; reusableMode: true; tint: page.pal ? page.pal.info : "#38BDF8" }
                }
            }

            DemoCard {
                id: c4
                pal: page.pal
                title: "04 · Positioning"
                note: "Quasar QTooltip Positioning → 本库 anchor / self 定位枚举 + offset / updatePosition()；Qt Quick 无 DOM 定位，由组件 _edgePt / _place 计算边缘锚点，如实标注自研路径。"
                status: "定位四例：anchor/self 组合 + offset，均由 _place() 真实计算"
                Column {
                    width: parent.width
                    spacing: 10
                    Repeater {
                        model: [
                            { a: "top", s: "bottom", t: "上方提示" },
                            { a: "bottom", s: "top", t: "下方提示" },
                            { a: "left", s: "right", t: "左侧提示" },
                            { a: "right", s: "left", t: "右侧提示" }
                        ]
                        delegate: Row {
                            id: posRow
                            required property var modelData
                            spacing: NovaTheme.spacingM
                            NovaChip { id: posChip; text: posRow.modelData.t; clickable: true; dense: true; onClicked: posTip.toggle() }
                            NovaTooltip { id: posTip; text: posRow.modelData.a + " / " + posRow.modelData.s; target: posChip; anchor: posRow.modelData.a; self: posRow.modelData.s; offset: 8 }
                        }
                    }
                }
            }

            Item { width: 1; height: 8 }
        }
    }
}
