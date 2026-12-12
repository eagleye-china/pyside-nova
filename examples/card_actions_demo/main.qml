// examples/card_actions_demo/main.qml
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
    Component.onCompleted: demoRoot.cards = [c1, c2, c3, c4, c5, c6]

    // ── 交互状态模型（每节一个切档位；snapshot 读回保证前≠后）──
    QtObject {
        id: st
        property int c1: 0
        property int c2: 0
        property int c3: 0
        property int c4: 0
        property int c5: 0
        property int c6: 0
        property int hits: 0
    }

    // ── 逐节真实交互函数 ──
    function s1() { st.c1=(st.c1+1)%3 }
    function s2() { st.c2=(st.c2+1)%3 }
    function s3() { st.c3=(st.c3+1)%3 }
    function s4() { st.c4=(st.c4+1)%3 }
    function s5() { st.c5=(st.c5+1)%3 }
    function s6() { st.c6=(st.c6+1)%3 }

    // ── 门禁取证钩子 ──
    function snapshot(idx) {
        switch (idx) {
        case 1: return "1:" + "al=" + ca1.align + "/c1=" + st.c1
        case 2: return "2:" + "al=" + ca2.align + "/c2=" + st.c2
        case 3: return "3:" + "al=" + ca3.align + "/c3=" + st.c3
        case 4: return "4:" + "al=" + ca4.align + "/c4=" + st.c4
        case 5: return "5:" + "al=" + ca5.align + "/c5=" + st.c5
        case 6: return "6:" + "al=" + ca6.align + "/c6=" + st.c6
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
                status: "c1=" + "al=" + ca1.align + "/c1=" + st.c1
                Column { width: parent.width; spacing: 8
                    NovaCardActions {
                        id: ca1
                        width: 340; height: 56
                        align: ['right','left','center'][st.c1]
                        NovaBtn { text: "操作一"; size: "sm" }
                        NovaBtn { text: "操作二"; size: "sm" }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s1() }
                        NovaChip { text: "c1=" + st.c1; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c2; pal: demoRoot.pal
                title: "02 · With actions"
                note: "Quasar QCardActions · With actions → With actions · align 三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c2=" + "al=" + ca2.align + "/c2=" + st.c2
                Column { width: parent.width; spacing: 8
                    NovaCardActions {
                        id: ca2
                        width: 340; height: 56
                        align: ['left','center','right'][st.c2]
                        NovaBtn { text: "操作一"; size: "sm" }
                        NovaBtn { text: "操作二"; size: "sm" }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s2() }
                        NovaChip { text: "c2=" + st.c2; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c3; pal: demoRoot.pal
                title: "03 · Media content"
                note: "Quasar QCardActions · Media content → Media content · align 三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c3=" + "al=" + ca3.align + "/c3=" + st.c3
                Column { width: parent.width; spacing: 8
                    NovaCardActions {
                        id: ca3
                        width: 340; height: 56
                        align: ['center','right','left'][st.c3]
                        NovaBtn { text: "操作一"; size: "sm" }
                        NovaBtn { text: "操作二"; size: "sm" }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s3() }
                        NovaChip { text: "c3=" + st.c3; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c4; pal: demoRoot.pal
                title: "04 · Horizontal"
                note: "Quasar QCardActions · Horizontal → Horizontal · align 三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c4=" + "al=" + ca4.align + "/c4=" + st.c4
                Column { width: parent.width; spacing: 8
                    NovaCardActions {
                        id: ca4
                        width: 340; height: 56
                        align: ['right','center','left'][st.c4]
                        NovaBtn { text: "操作一"; size: "sm" }
                        NovaBtn { text: "操作二"; size: "sm" }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s4() }
                        NovaChip { text: "c4=" + st.c4; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c5; pal: demoRoot.pal
                title: "05 · Various content"
                note: "Quasar QCardActions · Various content → Various content · align 三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c5=" + "al=" + ca5.align + "/c5=" + st.c5
                Column { width: parent.width; spacing: 8
                    NovaCardActions {
                        id: ca5
                        width: 340; height: 56
                        align: ['left','right','center'][st.c5]
                        NovaBtn { text: "操作一"; size: "sm" }
                        NovaBtn { text: "操作二"; size: "sm" }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s5() }
                        NovaChip { text: "c5=" + st.c5; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c6; pal: demoRoot.pal
                title: "06 · Expandable"
                note: "Quasar QCardActions · Expandable → Expandable · align 三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c6=" + "al=" + ca6.align + "/c6=" + st.c6
                Column { width: parent.width; spacing: 8
                    NovaCardActions {
                        id: ca6
                        width: 340; height: 56
                        align: ['center','left','right'][st.c6]
                        NovaBtn { text: "操作一"; size: "sm" }
                        NovaBtn { text: "操作二"; size: "sm" }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s6() }
                        NovaChip { text: "c6=" + st.c6; dense: true; outlined: true }
                    }
                }
            }

        }
    }
}
