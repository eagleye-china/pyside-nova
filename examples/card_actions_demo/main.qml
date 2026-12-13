// examples/card_actions_demo/main.qml
// A 路铺开：状态机/切档/双 switch 上收 _kit/DemoHarness.qml（语义与门禁契约不变）。
// NovaCardActions · Quasar Usage 6 节「逐节真交互」标杆页（第⑧批续批手写，非生成物）。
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
    readonly property string componentName: "NovaCardActions"
    readonly property var sections: ["Basic", "With actions", "Media content", "Horizontal", "Various content", "Expandable"]
    property var cards: []
    Component.onCompleted: {
        demoRoot.cards = [c1, c2, c3, c4, c5, c6]
        st.probes = [
            { get: function() { return "1:" + "al=" + ca1.align + "/c1=" + st.at(1) } },
            { get: function() { return "2:" + "al=" + ca2.align + "/c2=" + st.at(2) } },
            { get: function() { return "3:" + "al=" + ca3.align + "/c3=" + st.at(3) } },
            { get: function() { return "4:" + "al=" + ca4.align + "/c4=" + st.at(4) } },
            { get: function() { return "5:" + "al=" + ca5.align + "/c5=" + st.at(5) } },
            { get: function() { return "6:" + "al=" + ca6.align + "/c6=" + st.at(6) } }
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
                note: "Quasar QCardActions · Basic → Basic · align 三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c1=" + "al=" + ca1.align + "/c1=" + st.at(1)
                Column { width: parent.width; spacing: 8
                    NovaCardActions {
                        id: ca1
                        width: 340; height: 56
                        align: ['right','left','center'][st.at(1)]
                        NovaBtn { text: "操作一"; size: "sm" }
                        NovaBtn { text: "操作二"; size: "sm" }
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
                note: "Quasar QCardActions · With actions → With actions · align 三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c2=" + "al=" + ca2.align + "/c2=" + st.at(2)
                Column { width: parent.width; spacing: 8
                    NovaCardActions {
                        id: ca2
                        width: 340; height: 56
                        align: ['left','center','right'][st.at(2)]
                        NovaBtn { text: "操作一"; size: "sm" }
                        NovaBtn { text: "操作二"; size: "sm" }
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
                note: "Quasar QCardActions · Media content → Media content · align 三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c3=" + "al=" + ca3.align + "/c3=" + st.at(3)
                Column { width: parent.width; spacing: 8
                    NovaCardActions {
                        id: ca3
                        width: 340; height: 56
                        align: ['center','right','left'][st.at(3)]
                        NovaBtn { text: "操作一"; size: "sm" }
                        NovaBtn { text: "操作二"; size: "sm" }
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
                note: "Quasar QCardActions · Horizontal → Horizontal · align 三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c4=" + "al=" + ca4.align + "/c4=" + st.at(4)
                Column { width: parent.width; spacing: 8
                    NovaCardActions {
                        id: ca4
                        width: 340; height: 56
                        align: ['right','center','left'][st.at(4)]
                        NovaBtn { text: "操作一"; size: "sm" }
                        NovaBtn { text: "操作二"; size: "sm" }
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
                note: "Quasar QCardActions · Various content → Various content · align 三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c5=" + "al=" + ca5.align + "/c5=" + st.at(5)
                Column { width: parent.width; spacing: 8
                    NovaCardActions {
                        id: ca5
                        width: 340; height: 56
                        align: ['left','right','center'][st.at(5)]
                        NovaBtn { text: "操作一"; size: "sm" }
                        NovaBtn { text: "操作二"; size: "sm" }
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
                note: "Quasar QCardActions · Expandable → Expandable · align 三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c6=" + "al=" + ca6.align + "/c6=" + st.at(6)
                Column { width: parent.width; spacing: 8
                    NovaCardActions {
                        id: ca6
                        width: 340; height: 56
                        align: ['center','left','right'][st.at(6)]
                        NovaBtn { text: "操作一"; size: "sm" }
                        NovaBtn { text: "操作二"; size: "sm" }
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
