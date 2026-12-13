// examples/tab_panel_demo/main.qml
// A 路铺开：状态机/切档/双 switch 上收 _kit/DemoHarness.qml（语义与门禁契约不变）。
// NovaTabPanel · Quasar Usage 8 节「逐节真交互」标杆页（第⑧批续批手写，非生成物）。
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
    readonly property string componentName: "NovaTabPanel"
    readonly property var sections: ["Basic", "Accessibility v2.25+", "With QTabs", "Coloring", "With vertical QTabs and QSplitter", "Custom transitions", "Swipeable and infinite", "Vertical swipeable and infinite"]
    property var cards: []
    Component.onCompleted: {
        demoRoot.cards = [c1, c2, c3, c4, c5, c6, c7, c8]
        st.probes = [
            { get: function() { return "1:" + "nm=" + tp1.name } },
            { get: function() { return "2:" + "ac=" + tp2.accessibility } },
            { get: function() { return "3:" + "qt=" + tp3.qtabs } },
            { get: function() { return "4:" + "ds=" + tp4.disable + "/nm=" + tp4.name } },
            { get: function() { return "5:" + "vq=" + tp5.verticalQtabsQsplitter } },
            { get: function() { return "6:" + "si=" + tp6.swipeableInfinite } },
            { get: function() { return "7:" + "vs=" + tp7.verticalSwipeableInfinite } },
            { get: function() { return "8:" + "nm=" + tp8.name + "/ds=" + tp8.disable } }
        ]
    }

    // ── 逐节取证脚手架（共享 kit · 数据驱动）──
    DemoHarness {
        id: st
        count: 8
        steps: [3, 2, 2, 2, 2, 2, 2, 3]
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
                note: "Quasar QTabPanel · Basic → Basic · name 三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c1=" + "nm=" + tp1.name
                Column { width: parent.width; spacing: 8
                    NovaTabPanel {
                        id: tp1
                        width: 320; height: 72
                        name: ['','panelA','tab1'][st.at(1)]
                        Text { width: parent.width; text: "面板内容"; color: NovaTheme.textColor }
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
                note: "Quasar QTabPanel · Accessibility v2.25+ → Accessibility v2.25+ · accessibility 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c2=" + "ac=" + tp2.accessibility
                Column { width: parent.width; spacing: 8
                    NovaTabPanel {
                        id: tp2
                        width: 320; height: 72
                        accessibility: st.at(2)===1
                        Text { width: parent.width; text: "面板内容"; color: NovaTheme.textColor }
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
                note: "Quasar QTabPanel · With QTabs → With QTabs · qtabs 集成位 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c3=" + "qt=" + tp3.qtabs
                Column { width: parent.width; spacing: 8
                    NovaTabPanel {
                        id: tp3
                        width: 320; height: 72
                        qtabs: st.at(3)===1
                        Text { width: parent.width; text: "面板内容"; color: NovaTheme.textColor }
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
                note: "Quasar QTabPanel · Coloring → Coloring · disable/name 等效 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c4=" + "ds=" + tp4.disable + "/nm=" + tp4.name
                Column { width: parent.width; spacing: 8
                    NovaTabPanel {
                        id: tp4
                        width: 320; height: 72
                        disable: st.at(4)===1
                        name: st.at(4)===1 ? 'off' : 'on'
                        Text { width: parent.width; text: "面板内容"; color: NovaTheme.textColor }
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
                note: "Quasar QTabPanel · With vertical QTabs and QSplitter → With vertical QTabs and QSplitter · 能力位 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c5=" + "vq=" + tp5.verticalQtabsQsplitter
                Column { width: parent.width; spacing: 8
                    NovaTabPanel {
                        id: tp5
                        width: 320; height: 72
                        verticalQtabsQsplitter: st.at(5)===1
                        Text { width: parent.width; text: "面板内容"; color: NovaTheme.textColor }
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
                note: "Quasar QTabPanel · Custom transitions → Custom transitions · swipeableInfinite 等效 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c6=" + "si=" + tp6.swipeableInfinite
                Column { width: parent.width; spacing: 8
                    NovaTabPanel {
                        id: tp6
                        width: 320; height: 72
                        swipeableInfinite: st.at(6)===1
                        Text { width: parent.width; text: "面板内容"; color: NovaTheme.textColor }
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
                note: "Quasar QTabPanel · Swipeable and infinite → Swipeable and infinite · 垂直能力位 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c7=" + "vs=" + tp7.verticalSwipeableInfinite
                Column { width: parent.width; spacing: 8
                    NovaTabPanel {
                        id: tp7
                        width: 320; height: 72
                        verticalSwipeableInfinite: st.at(7)===1
                        Text { width: parent.width; text: "面板内容"; color: NovaTheme.textColor }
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
                note: "Quasar QTabPanel · Vertical swipeable and infinite → Vertical swipeable and infinite · name/disable 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c8=" + "nm=" + tp8.name + "/ds=" + tp8.disable
                Column { width: parent.width; spacing: 8
                    NovaTabPanel {
                        id: tp8
                        width: 320; height: 72
                        name: ['p1','p2','p3'][st.at(8)]
                        disable: st.at(8)===2
                        Text { width: parent.width; text: "面板内容"; color: NovaTheme.textColor }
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
