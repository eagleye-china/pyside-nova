// examples/page_scroller_demo/main.qml
// A 路铺开：状态机/切档/双 switch 上收 _kit/DemoHarness.qml（语义与门禁契约不变）。
// NovaPageScroller · Quasar Usage 3 节「逐节真交互」标杆页（容器布局续批手写，非生成物）。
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
    readonly property string componentName: "NovaPageScroller"
    readonly property var sections: ["Basic", "Expanded", "Reverse"]
    property var cards: []
    Component.onCompleted: {
        demoRoot.cards = [c1, c2, c3]
        st.probes = [
            { get: function() { return "1:" + "pos=" + (sr1.position) } },
            { get: function() { return "2:" + "exp=" + (sr2.expand) } },
            { get: function() { return "3:" + "rev=" + (sr3.reverse) + "/" + "off=" + (sr3.scrollOffset) } }
        ]
        st.effects = [
            null,
            null,
            function() { sr3.refresh() }
        ]
    }

    // ── 逐节取证脚手架（共享 kit · 数据驱动）──
    DemoHarness {
        id: st
        count: 3
        steps: [3, 2, 2]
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
                    model: 3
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
                note: "Quasar QPageScroller · Basic → position 六向枚举切换读回。"
                status: "c1=" + "pos=" + (sr1.position)
                Column { width: parent.width; spacing: 8
                    NovaPageScroller {
                        id: sr1
                        width: parent.width; height: 56
                        position: ['bottom-right','top-left','bottom-left'][st.at(1)]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(1) }
                        NovaChip { text: "c1=" + st.at(1); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c2; pal: demoRoot.pal
                title: "02 · Expanded"
                note: "Quasar QPageScroller · Expanded → expand 与 offset 切换读回。"
                status: "c2=" + "exp=" + (sr2.expand)
                Column { width: parent.width; spacing: 8
                    NovaPageScroller {
                        id: sr2
                        width: parent.width; height: 56
                        expand: st.at(2)===1
                                                offset: st.at(2)===1 ? [24,24] : [18,18]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(2) }
                        NovaChip { text: "c2=" + st.at(2); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c3; pal: demoRoot.pal
                title: "03 · Reverse"
                note: "Quasar QPageScroller · Reverse → refresh 真调用 + reverse/scrollOffset 切换读回。"
                status: "c3=" + "rev=" + (sr3.reverse) + "/" + "off=" + (sr3.scrollOffset)
                Column { width: parent.width; spacing: 8
                    NovaPageScroller {
                        id: sr3
                        width: parent.width; height: 56
                        reverse: st.at(3)===1
                                                scrollOffset: st.at(3)===1 ? 80 : 0
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(3) }
                        NovaChip { text: "c3=" + st.at(3); dense: true; outlined: true }
                    }
                }
            }

        }
    }
}
