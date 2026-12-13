// examples/tooltip_demo/main.qml
// A 路铺开：状态机/切档/双 switch 上收 _kit/DemoHarness.qml（语义与门禁契约不变）。
// NovaTooltip · Quasar Usage 4 节「逐节真交互」标杆页（第④批续批手写，非生成物）。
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
    readonly property string componentName: "NovaTooltip"
    readonly property var sections: ["Customize", "Transitions", "Reusable", "Positioning"]
    property var cards: []
    Component.onCompleted: {
        demoRoot.cards = [c1, c2, c3, c4]
        st.probes = [
            { get: function() { return "1:" + "tx=" + (tt1.text) } },
            { get: function() { return "2:" + "tm=" + (tt2.transitionsMode) } },
            { get: function() { return "3:" + "rm=" + (tt3.reusableMode) } },
            { get: function() { return "4:" + "a=" + (tt4.anchor) } }
        ]
    }

    // ── 逐节取证脚手架（共享 kit · 数据驱动）──
    DemoHarness {
        id: st
        count: 4
        steps: [3, 2, 2, 3]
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
                    model: 4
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
                title: "01 · Customize"
                note: "Quasar QTooltip · Customize → text/maxWidth 可观测属性切档读回。"
                status: "c1=" + "tx=" + (tt1.text)
                Column { width: parent.width; spacing: 8
                    NovaTooltip {
                        id: tt1
                        width: parent.width; height: 56
                        text: ['','Tip A','Tip B'][st.at(1)]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(1) }
                        NovaChip { text: "c1=" + st.at(1); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c2; pal: demoRoot.pal
                title: "02 · Transitions"
                note: "Quasar QTooltip · Transitions → transitionsMode 能力位切换读回。"
                status: "c2=" + "tm=" + (tt2.transitionsMode)
                Column { width: parent.width; spacing: 8
                    NovaTooltip {
                        id: tt2
                        width: parent.width; height: 56
                        transitionsMode: st.at(2)===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(2) }
                        NovaChip { text: "c2=" + st.at(2); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c3; pal: demoRoot.pal
                title: "03 · Reusable"
                note: "Quasar QTooltip · Reusable → reusableMode 能力位切换读回。"
                status: "c3=" + "rm=" + (tt3.reusableMode)
                Column { width: parent.width; spacing: 8
                    NovaTooltip {
                        id: tt3
                        width: parent.width; height: 56
                        reusableMode: st.at(3)===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(3) }
                        NovaChip { text: "c3=" + st.at(3); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c4; pal: demoRoot.pal
                title: "04 · Positioning"
                note: "Quasar QTooltip · Positioning → anchor/self 锚点三档切换读回。"
                status: "c4=" + "a=" + (tt4.anchor)
                Column { width: parent.width; spacing: 8
                    NovaTooltip {
                        id: tt4
                        width: parent.width; height: 56
                        anchor: ['bottom middle','top middle','center middle'][st.at(4)]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(4) }
                        NovaChip { text: "c4=" + st.at(4); dense: true; outlined: true }
                    }
                }
            }

        }
    }
}
