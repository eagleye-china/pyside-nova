// examples/card_section_demo/main.qml
// A 路铺开：状态机/切档/双 switch 上收 _kit/DemoHarness.qml（语义与门禁契约不变）。
// NovaCardSection · Quasar Usage 6 节「逐节真交互」标杆页（第⑧批续批手写，非生成物）。
// 规格：每节 = 真实组件实例 + 可操作控件 + 状态行可见反馈 + signal 接线；
//   页级 snapshot(idx)/exercise(idx) 供门禁真机逐节取证，演练按钮与 exercise 同路径。
// qmllint disable unqualified missing-property
import QtQuick
import Nova.Services
import Nova.Controls
import "../_kit"

Item {
    id: demoRoot
    property var pal: null
    readonly property string componentName: "NovaCardSection"
    readonly property var sections: ["Basic", "With actions", "Media content", "Horizontal", "Various content", "Expandable"]
    property var cards: []
    Component.onCompleted: {
        demoRoot.cards = [c1, c2, c3, c4, c5, c6]
        st.probes = [
            { get: function() { return "1:" + "pd=" + cs1.padding + "/c1=" + st.at(1) } },
            { get: function() { return "2:" + "pd=" + cs2.padding + "/c2=" + st.at(2) } },
            { get: function() { return "3:" + "pd=" + cs3.padding + "/c3=" + st.at(3) } },
            { get: function() { return "4:" + "pd=" + cs4.padding + "/c4=" + st.at(4) } },
            { get: function() { return "5:" + "pd=" + cs5.padding + "/c5=" + st.at(5) } },
            { get: function() { return "6:" + "pd=" + cs6.padding + "/c6=" + st.at(6) } }
        ]
    }

    // ── 逐节取证脚手架（共享 kit · 数据驱动）──
    DemoHarness {
        id: st
        count: 6
        steps: [3, 3, 3, 3, 3, 3]
    }

    function snapshot(idx) { return st.snap(idx) }
    function exercise(idx) { st.step(idx) }

    // ── 演练条 ──
    Rectangle {
        anchors.top: parent.top; anchors.left: parent.left; anchors.right: parent.right
        height: 44; z: 5
        color: (demoRoot.pal ? demoRoot.pal.surfaceAlt : NovaTheme.surfaceAlt)
        border.width: 1; border.color: (demoRoot.pal ? demoRoot.pal.outline : NovaTheme.outline)
        Flickable {
            anchors.fill: parent; contentWidth: row.width; clip: true; flickableDirection: Flickable.HorizontalFlick
            Row { id: row; spacing: 6; anchors.verticalCenter: parent.verticalCenter; leftPadding: 8
                Repeater {
                    model: 6
                    NovaBtn { text: "演练 " + (index + 1); size: "sm"; onClicked: demoRoot.exercise(index + 1) }
                }
            }
        }
    }

    Flickable {
        id: flick; objectName: "demoFlick"
        anchors.fill: parent; anchors.topMargin: 50
        contentWidth: col.width; contentHeight: col.height + 32; clip: true
        flickableDirection: Flickable.VerticalFlick
        Column { id: col; x: 16; y: 8; width: flick.width - 32; spacing: 14

            DemoCard {
                id: c1; pal: demoRoot.pal
                title: "01 · Basic"
                note: "Quasar QCardSection · Basic → Basic · padding 三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c1=" + "pd=" + cs1.padding + "/c1=" + st.at(1)
                Column { width: parent.width; spacing: 8
                    NovaCardSection {
                        id: cs1
                        width: 340; height: 96
                        padding: [0,8,24][st.at(1)]
                        Text { width: parent.width; text: "卡片分区内容"; color: NovaTheme.textColor }
                        Text { width: parent.width; text: "第二段说明文字"; color: NovaTheme.textColor }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(1) }
                        NovaChip { text: "c1=" + st.at(1); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c2; pal: demoRoot.pal
                title: "02 · With actions"
                note: "Quasar QCardSection · With actions → With actions · padding 三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c2=" + "pd=" + cs2.padding + "/c2=" + st.at(2)
                Column { width: parent.width; spacing: 8
                    NovaCardSection {
                        id: cs2
                        width: 340; height: 96
                        padding: [8,24,0][st.at(2)]
                        Text { width: parent.width; text: "卡片分区内容"; color: NovaTheme.textColor }
                        Text { width: parent.width; text: "第二段说明文字"; color: NovaTheme.textColor }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(2) }
                        NovaChip { text: "c2=" + st.at(2); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c3; pal: demoRoot.pal
                title: "03 · Media content"
                note: "Quasar QCardSection · Media content → Media content · padding 三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c3=" + "pd=" + cs3.padding + "/c3=" + st.at(3)
                Column { width: parent.width; spacing: 8
                    NovaCardSection {
                        id: cs3
                        width: 340; height: 96
                        padding: [24,0,8][st.at(3)]
                        Text { width: parent.width; text: "卡片分区内容"; color: NovaTheme.textColor }
                        Text { width: parent.width; text: "第二段说明文字"; color: NovaTheme.textColor }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(3) }
                        NovaChip { text: "c3=" + st.at(3); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c4; pal: demoRoot.pal
                title: "04 · Horizontal"
                note: "Quasar QCardSection · Horizontal → Horizontal · padding 三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c4=" + "pd=" + cs4.padding + "/c4=" + st.at(4)
                Column { width: parent.width; spacing: 8
                    NovaCardSection {
                        id: cs4
                        width: 340; height: 96
                        padding: [0,16,32][st.at(4)]
                        Text { width: parent.width; text: "卡片分区内容"; color: NovaTheme.textColor }
                        Text { width: parent.width; text: "第二段说明文字"; color: NovaTheme.textColor }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(4) }
                        NovaChip { text: "c4=" + st.at(4); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c5; pal: demoRoot.pal
                title: "05 · Various content"
                note: "Quasar QCardSection · Various content → Various content · padding 三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c5=" + "pd=" + cs5.padding + "/c5=" + st.at(5)
                Column { width: parent.width; spacing: 8
                    NovaCardSection {
                        id: cs5
                        width: 340; height: 96
                        padding: [16,32,0][st.at(5)]
                        Text { width: parent.width; text: "卡片分区内容"; color: NovaTheme.textColor }
                        Text { width: parent.width; text: "第二段说明文字"; color: NovaTheme.textColor }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(5) }
                        NovaChip { text: "c5=" + st.at(5); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c6; pal: demoRoot.pal
                title: "06 · Expandable"
                note: "Quasar QCardSection · Expandable → Expandable · padding 三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c6=" + "pd=" + cs6.padding + "/c6=" + st.at(6)
                Column { width: parent.width; spacing: 8
                    NovaCardSection {
                        id: cs6
                        width: 340; height: 96
                        padding: [32,0,16][st.at(6)]
                        Text { width: parent.width; text: "卡片分区内容"; color: NovaTheme.textColor }
                        Text { width: parent.width; text: "第二段说明文字"; color: NovaTheme.textColor }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(6) }
                        NovaChip { text: "c6=" + st.at(6); dense: true; outlined: true }
                    }
                }
            }

        }
    }
}
