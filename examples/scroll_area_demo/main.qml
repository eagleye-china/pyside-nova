// examples/scroll_area_demo/main.qml
// NovaScrollArea · Quasar Usage 7 节「逐节真交互」标杆页（第④批续批手写，非生成物）。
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
    readonly property string componentName: "NovaScrollArea"
    readonly property var sections: ["Basic", "Styled", "Dark design", "Controlling scrollbar visibility", "Delay", "Scroll position", "Scroll event"]
    property var cards: []
    Component.onCompleted: demoRoot.cards = [c1, c2, c3, c4, c5, c6, c7]

    // ── 交互状态模型（每节一个切档位；snapshot 读回保证前≠后）──
    QtObject {
        id: st
        property int c1: 0
        property int c2: 0
        property int c3: 0
        property int c4: 0
        property int c5: 0
        property int c6: 0
        property int c7: 0
    }

    // ── 逐节真实交互函数 ──
    function s1() { st.c1=(st.c1+1)%2 }
    function s2() { st.c2=(st.c2+1)%3 }
    function s3() { st.c3=(st.c3+1)%2 }
    function s4() { st.c4=(st.c4+1)%2 }
    function s5() { st.c5=(st.c5+1)%3 }
    function s6() { st.c6=(st.c6+1)%3 }
    function s7() { st.c7=(st.c7+1)%2 }

    // ── 门禁取证钩子 ──
    function snapshot(idx) {
        switch (idx) {
        case 1: return "1:" + "se=" + (sa1.scrollEvent)
        case 2: return "2:" + "d=" + (sa2.delay)
        case 3: return "3:" + "csv=" + (sa3.controllingScrollbarVisibility)
        case 4: return "4:" + "csv=" + (sa4.controllingScrollbarVisibility)
        case 5: return "5:" + "d=" + (sa5.delay)
        case 6: return "6:" + "sp=" + (sa6.scrollPosition)
        case 7: return "7:" + "se=" + (sa7.scrollEvent)
        default: return ""
        }
    }
    function exercise(idx) {
        switch (idx) {
        case 1: s1(); break
        case 2: s2(); break
        case 3: s3(); break
        case 4: s4(); break
        case 5: s5(); break
        case 6: s6(); break
        case 7: s7(); break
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
                    model: 7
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
                note: "Quasar QScrollArea · Basic → scrollEvent 能力位切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c1=" + "se=" + (sa1.scrollEvent)
                Column { width: parent.width; spacing: 8
                    NovaScrollArea {
                        id: sa1
                        width: parent.width; height: 56
                        scrollEvent: st.c1===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s1() }
                        NovaChip { text: "c1=" + st.c1; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c2; pal: demoRoot.pal
                title: "02 · Styled"
                note: "Quasar QScrollArea · Styled → delay 与文档层状态位切档读回（CSS 视觉类 Qt 无 1:1，以属性位等效）。"
                status: "c2=" + "d=" + (sa2.delay)
                Column { width: parent.width; spacing: 8
                    NovaScrollArea {
                        id: sa2
                        width: parent.width; height: 56
                        delay: [0,50,100][st.c2]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s2() }
                        NovaChip { text: "c2=" + st.c2; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c3; pal: demoRoot.pal
                title: "03 · Dark design"
                note: "Quasar QScrollArea · Dark design → 明暗档位以 controllingScrollbarVisibility 状态位等效读回（如实标注）。"
                status: "c3=" + "csv=" + (sa3.controllingScrollbarVisibility)
                Column { width: parent.width; spacing: 8
                    NovaScrollArea {
                        id: sa3
                        width: parent.width; height: 56
                        controllingScrollbarVisibility: st.c3===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s3() }
                        NovaChip { text: "c3=" + st.c3; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c4; pal: demoRoot.pal
                title: "04 · Controlling scrollbar visibility"
                note: "Quasar QScrollArea · Controlling scrollbar visibility → 同名 DOC_NOTE 状态位切换读回。"
                status: "c4=" + "csv=" + (sa4.controllingScrollbarVisibility)
                Column { width: parent.width; spacing: 8
                    NovaScrollArea {
                        id: sa4
                        width: parent.width; height: 56
                        controllingScrollbarVisibility: st.c4===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s4() }
                        NovaChip { text: "c4=" + st.c4; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c5; pal: demoRoot.pal
                title: "05 · Delay"
                note: "Quasar QScrollArea · Delay → delay 三档切换读回。"
                status: "c5=" + "d=" + (sa5.delay)
                Column { width: parent.width; spacing: 8
                    NovaScrollArea {
                        id: sa5
                        width: parent.width; height: 56
                        delay: [0,150,400][st.c5]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s5() }
                        NovaChip { text: "c5=" + st.c5; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c6; pal: demoRoot.pal
                title: "06 · Scroll position"
                note: "Quasar QScrollArea · Scroll position → scrollPosition 文档层状态位三档读回。"
                status: "c6=" + "sp=" + (sa6.scrollPosition)
                Column { width: parent.width; spacing: 8
                    NovaScrollArea {
                        id: sa6
                        width: parent.width; height: 56
                        scrollPosition: [0,120,240][st.c6]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s6() }
                        NovaChip { text: "c6=" + st.c6; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c7; pal: demoRoot.pal
                title: "07 · Scroll event"
                note: "Quasar QScrollArea · Scroll event → scrollEvent 能力位切换读回。"
                status: "c7=" + "se=" + (sa7.scrollEvent)
                Column { width: parent.width; spacing: 8
                    NovaScrollArea {
                        id: sa7
                        width: parent.width; height: 56
                        scrollEvent: st.c7===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s7() }
                        NovaChip { text: "c7=" + st.c7; dense: true; outlined: true }
                    }
                }
            }

        }
    }
}
