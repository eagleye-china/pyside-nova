// examples/tab_panels_demo/main.qml
// A 路铺开：状态机/切档/双 switch 上收 _kit/DemoHarness.qml（语义与门禁契约不变）。
// NovaTabPanels · Quasar Usage 8 节「逐节真交互」标杆页（第⑧批续批手写，非生成物）。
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
    readonly property string componentName: "NovaTabPanels"
    readonly property var sections: ["Basic", "Accessibility v2.25+", "With QTabs", "Coloring", "With vertical QTabs and QSplitter", "Custom transitions", "Swipeable and infinite", "Vertical swipeable and infinite"]
    property var cards: []
    Component.onCompleted: {
        demoRoot.cards = [c1, c2, c3, c4, c5, c6, c7, c8]
        st.probes = [
            { get: function() { return "1:" + "an=" + tps1.animated + "/ct=" + tps1.count } },
            { get: function() { return "2:" + "td=" + tps2.transitionDuration } },
            { get: function() { return "3:" + "mv=" + tps3.modelValue + "/ci=" + tps3.currentIndex } },
            { get: function() { return "4:" + "inf=" + tps4.infinite } },
            { get: function() { return "5:" + "vt=" + tps5.vertical } },
            { get: function() { return "6:" + "td=" + tps6.transitionDuration + "/ht=" + st.hits } },
            { get: function() { return "7:" + "sw=" + tps7.swipeable + "/inf=" + tps7.infinite } },
            { get: function() { return "8:" + "vt=" + tps8.vertical + "/sw=" + tps8.swipeable } }
        ]
    }

    // ── 逐节取证脚手架（共享 kit · 数据驱动）──
    DemoHarness {
        id: st
        count: 8
        steps: [2, 3, 3, 2, 2, 3, 2, 2]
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
                    model: 8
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
                note: "Quasar QTabPanels · Basic → Basic · animated + count 只读派生 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c1=" + "an=" + tps1.animated + "/ct=" + tps1.count
                Column { width: parent.width; spacing: 8
                    NovaTabPanels {
                        id: tps1
                        width: 340; height: 120
                        animated: st.at(1)===1
                        NovaTabPanel { width: parent.width; name: "p1"; Text { width: parent.width; text: "面板一内容"; color: NovaTheme.textColor } }
                        NovaTabPanel { width: parent.width; name: "p2"; Text { width: parent.width; text: "面板二内容"; color: NovaTheme.textColor } }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(1) }
                        NovaChip { text: "c1=" + st.at(1); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c2; pal: demoRoot.pal
                title: "02 · Accessibility v2.25+"
                note: "Quasar QTabPanels · Accessibility v2.25+ → Accessibility v2.25+ · transitionDuration 三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c2=" + "td=" + tps2.transitionDuration
                Column { width: parent.width; spacing: 8
                    NovaTabPanels {
                        id: tps2
                        width: 340; height: 120
                        transitionDuration: [200,300,500][st.at(2)]
                        NovaTabPanel { width: parent.width; name: "p1"; Text { width: parent.width; text: "面板一内容"; color: NovaTheme.textColor } }
                        NovaTabPanel { width: parent.width; name: "p2"; Text { width: parent.width; text: "面板二内容"; color: NovaTheme.textColor } }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(2) }
                        NovaChip { text: "c2=" + st.at(2); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c3; pal: demoRoot.pal
                title: "03 · With QTabs"
                note: "Quasar QTabPanels · With QTabs → With QTabs · 受控 modelValue 等效驱动 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c3=" + "mv=" + tps3.modelValue + "/ci=" + tps3.currentIndex
                Column { width: parent.width; spacing: 8
                    NovaTabPanels {
                        id: tps3
                        width: 340; height: 120
                        modelValue: ['p1','p2','p1'][st.at(3)]
                        onUpdateModelValue: function(n){ st.hit() }
                        NovaTabPanel { width: parent.width; name: "p1"; Text { width: parent.width; text: "面板一内容"; color: NovaTheme.textColor } }
                        NovaTabPanel { width: parent.width; name: "p2"; Text { width: parent.width; text: "面板二内容"; color: NovaTheme.textColor } }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(3) }
                        NovaChip { text: "c3=" + st.at(3); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c4; pal: demoRoot.pal
                title: "04 · Coloring"
                note: "Quasar QTabPanels · Coloring → Coloring · infinite 等效 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c4=" + "inf=" + tps4.infinite
                Column { width: parent.width; spacing: 8
                    NovaTabPanels {
                        id: tps4
                        width: 340; height: 120
                        infinite: st.at(4)===1
                        NovaTabPanel { width: parent.width; name: "p1"; Text { width: parent.width; text: "面板一内容"; color: NovaTheme.textColor } }
                        NovaTabPanel { width: parent.width; name: "p2"; Text { width: parent.width; text: "面板二内容"; color: NovaTheme.textColor } }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(4) }
                        NovaChip { text: "c4=" + st.at(4); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c5; pal: demoRoot.pal
                title: "05 · With vertical QTabs and QSplitter"
                note: "Quasar QTabPanels · With vertical QTabs and QSplitter → With vertical QTabs and QSplitter · vertical 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c5=" + "vt=" + tps5.vertical
                Column { width: parent.width; spacing: 8
                    NovaTabPanels {
                        id: tps5
                        width: 340; height: 120
                        vertical: st.at(5)===1
                        NovaTabPanel { width: parent.width; name: "p1"; Text { width: parent.width; text: "面板一内容"; color: NovaTheme.textColor } }
                        NovaTabPanel { width: parent.width; name: "p2"; Text { width: parent.width; text: "面板二内容"; color: NovaTheme.textColor } }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(5) }
                        NovaChip { text: "c5=" + st.at(5); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c6; pal: demoRoot.pal
                title: "06 · Custom transitions"
                note: "Quasar QTabPanels · Custom transitions → Custom transitions · transitionDuration + 信号 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c6=" + "td=" + tps6.transitionDuration + "/ht=" + st.hits
                Column { width: parent.width; spacing: 8
                    NovaTabPanels {
                        id: tps6
                        width: 340; height: 120
                        transitionDuration: [300,600,150][st.at(6)]
                        onBeforeTransition: function(i){ st.hit() }
                        NovaTabPanel { width: parent.width; name: "p1"; Text { width: parent.width; text: "面板一内容"; color: NovaTheme.textColor } }
                        NovaTabPanel { width: parent.width; name: "p2"; Text { width: parent.width; text: "面板二内容"; color: NovaTheme.textColor } }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(6) }
                        NovaChip { text: "c6=" + st.at(6); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c7; pal: demoRoot.pal
                title: "07 · Swipeable and infinite"
                note: "Quasar QTabPanels · Swipeable and infinite → Swipeable and infinite · swipeable/infinite 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c7=" + "sw=" + tps7.swipeable + "/inf=" + tps7.infinite
                Column { width: parent.width; spacing: 8
                    NovaTabPanels {
                        id: tps7
                        width: 340; height: 120
                        swipeable: st.at(7)===1
                        infinite: st.at(7)===1
                        NovaTabPanel { width: parent.width; name: "p1"; Text { width: parent.width; text: "面板一内容"; color: NovaTheme.textColor } }
                        NovaTabPanel { width: parent.width; name: "p2"; Text { width: parent.width; text: "面板二内容"; color: NovaTheme.textColor } }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(7) }
                        NovaChip { text: "c7=" + st.at(7); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c8; pal: demoRoot.pal
                title: "08 · Vertical swipeable and infinite"
                note: "Quasar QTabPanels · Vertical swipeable and infinite → Vertical swipeable and infinite · vertical/swipeable 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c8=" + "vt=" + tps8.vertical + "/sw=" + tps8.swipeable
                Column { width: parent.width; spacing: 8
                    NovaTabPanels {
                        id: tps8
                        width: 340; height: 120
                        vertical: st.at(8)===1
                        swipeable: st.at(8)===1
                        NovaTabPanel { width: parent.width; name: "p1"; Text { width: parent.width; text: "面板一内容"; color: NovaTheme.textColor } }
                        NovaTabPanel { width: parent.width; name: "p2"; Text { width: parent.width; text: "面板二内容"; color: NovaTheme.textColor } }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(8) }
                        NovaChip { text: "c8=" + st.at(8); dense: true; outlined: true }
                    }
                }
            }

        }
    }
}
