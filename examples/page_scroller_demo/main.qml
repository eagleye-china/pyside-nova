// examples/page_scroller_demo/main.qml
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
    Component.onCompleted: demoRoot.cards = [c1, c2, c3]

    // ── 交互状态模型（每节一个切档位；snapshot 读回保证前≠后）──
    QtObject {
        id: st
        property int c1: 0
        property int c2: 0
        property int c3: 0
    }

    // ── 逐节真实交互函数 ──
    function s1() { st.c1=(st.c1+1)%3 }
    function s2() { st.c2=(st.c2+1)%2 }
    function s3() { st.c3=(st.c3+1)%2; sr3.refresh() }

    // ── 门禁取证钩子 ──
    function snapshot(idx) {
        switch (idx) {
        case 1: return "1:" + "pos=" + (sr1.position)
        case 2: return "2:" + "exp=" + (sr2.expand)
        case 3: return "3:" + "rev=" + (sr3.reverse) + "/" + "off=" + (sr3.scrollOffset)
        default: return ""
        }
    }
    function exercise(idx) {
        switch (idx) {
        case 1: s1(); break
        case 2: s2(); break
        case 3: s3(); break
        }
    }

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
                        position: ['bottom-right','top-left','bottom-left'][st.c1]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s1() }
                        NovaChip { text: "c1=" + st.c1; dense: true; outlined: true }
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
                        expand: st.c2===1
                                                offset: st.c2===1 ? [24,24] : [18,18]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s2() }
                        NovaChip { text: "c2=" + st.c2; dense: true; outlined: true }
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
                        reverse: st.c3===1
                                                scrollOffset: st.c3===1 ? 80 : 0
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s3() }
                        NovaChip { text: "c3=" + st.c3; dense: true; outlined: true }
                    }
                }
            }

        }
    }
}
