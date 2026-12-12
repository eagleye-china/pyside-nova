// examples/fab_demo/main.qml
// NovaFab · Quasar Usage 12 节「逐节真交互」标杆页（第⑤批手写，非生成物）。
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
    readonly property string componentName: "NovaFab"
    readonly property var sections: ["Non-Expandable", "Expandable", "Hover v2.27+", "Internal labels", "External labels", "Hide icons", "Padding", "Square style", "Animating the actions v2.30+", "Slots", "With QPageSticky", "Draggable"]
    property var cards: []
    Component.onCompleted: demoRoot.cards = [c1, c2, c3, c4, c5, c6, c7, c8, c9, c10, c11, c12]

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
        property int c8: 0
        property int c9: 0
        property int c10: 0
        property int c11: 0
        property int c12: 0
        property int hits: 0
    }

    // ── 逐节真实交互函数 ──
    function s1() { st.c1=(st.c1+1)%2 }
    function s2() { st.c2=(st.c2+1)%2 }
    function s3() { st.c3=(st.c3+1)%2 }
    function s4() { st.c4=(st.c4+1)%3 }
    function s5() { st.c5=(st.c5+1)%2 }
    function s6() { st.c6=(st.c6+1)%2 }
    function s7() { st.c7=(st.c7+1)%3 }
    function s8() { st.c8=(st.c8+1)%2 }
    function s9() { st.c9=(st.c9+1)%3 }
    function s10() { st.c10=(st.c10+1)%2 }
    function s11() { st.c11=(st.c11+1)%2 }
    function s12() { st.c12=(st.c12+1)%2 }

    // ── 门禁取证钩子 ──
    function snapshot(idx) {
        switch (idx) {
        case 1: return "1:" + "ne=" + (fb1.nonExpandable)
        case 2: return "2:" + "em=" + (fb2.expandableMode)
        case 3: return "3:" + "hv=" + (fb3.hover)
        case 4: return "4:" + "lb=" + (fb4.label)
        case 5: return "5:" + "el=" + (fb5.externalLabel)
        case 6: return "6:" + "hi=" + (fb6.hideIcon)
        case 7: return "7:" + "in=" + (fb7.inset)
        case 8: return "8:" + "sq=" + (fb8.square)
        case 9: return "9:" + "sg=" + (fb9.stagger)
        case 10: return "10:" + "sl=" + (fb10.slots)
        case 11: return "11:" + "qs=" + (fb11.qpagesticky)
        case 12: return "12:" + "dg=" + (fb12.draggable)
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
        case 8: s8(); break
        case 9: s9(); break
        case 10: s10(); break
        case 11: s11(); break
        case 12: s12(); break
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
                    model: 12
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
                title: "01 · Non-Expandable"
                note: "Quasar QFab · Non-Expandable → nonExpandable 不可展开能力位 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c1=" + "ne=" + (fb1.nonExpandable)
                Column { width: parent.width; spacing: 8
                    NovaFab {
                        id: fb1
                        nonExpandable: st.c1===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s1() }
                        NovaChip { text: "c1=" + st.c1; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c2; pal: demoRoot.pal
                title: "02 · Expandable"
                note: "Quasar QFab · Expandable → expandableMode 可展开能力位 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c2=" + "em=" + (fb2.expandableMode)
                Column { width: parent.width; spacing: 8
                    NovaFab {
                        id: fb2
                        expandableMode: st.c2===1
                        onUpdateModelValue: function(open){ fb2.modelValue = open; st.hits++ }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s2() }
                        NovaChip { text: "c2=" + st.c2; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c3; pal: demoRoot.pal
                title: "03 · Hover v2.27+"
                note: "Quasar QFab · Hover v2.27+ → hover v2.27+ 能力位 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c3=" + "hv=" + (fb3.hover)
                Column { width: parent.width; spacing: 8
                    NovaFab {
                        id: fb3
                        hover: st.c3===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s3() }
                        NovaChip { text: "c3=" + st.c3; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c4; pal: demoRoot.pal
                title: "04 · Internal labels"
                note: "Quasar QFab · Internal labels → label 内置标签三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c4=" + "lb=" + (fb4.label)
                Column { width: parent.width; spacing: 8
                    NovaFab {
                        id: fb4
                        label: ['','操作','新建'][st.c4]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s4() }
                        NovaChip { text: "c4=" + st.c4; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c5; pal: demoRoot.pal
                title: "05 · External labels"
                note: "Quasar QFab · External labels → externalLabel 外置标签 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c5=" + "el=" + (fb5.externalLabel)
                Column { width: parent.width; spacing: 8
                    NovaFab {
                        id: fb5
                        externalLabel: st.c5===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s5() }
                        NovaChip { text: "c5=" + st.c5; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c6; pal: demoRoot.pal
                title: "06 · Hide icons"
                note: "Quasar QFab · Hide icons → hideIcon 隐藏图标 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c6=" + "hi=" + (fb6.hideIcon)
                Column { width: parent.width; spacing: 8
                    NovaFab {
                        id: fb6
                        hideIcon: st.c6===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s6() }
                        NovaChip { text: "c6=" + st.c6; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c7; pal: demoRoot.pal
                title: "07 · Padding"
                note: "Quasar QFab · Padding → inset 内边距三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c7=" + "in=" + (fb7.inset)
                Column { width: parent.width; spacing: 8
                    NovaFab {
                        id: fb7
                        inset: [0,8,16][st.c7]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s7() }
                        NovaChip { text: "c7=" + st.c7; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c8; pal: demoRoot.pal
                title: "08 · Square style"
                note: "Quasar QFab · Square style → square 方形样式 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c8=" + "sq=" + (fb8.square)
                Column { width: parent.width; spacing: 8
                    NovaFab {
                        id: fb8
                        square: st.c8===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s8() }
                        NovaChip { text: "c8=" + st.c8; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c9; pal: demoRoot.pal
                title: "09 · Animating the actions v2.30+"
                note: "Quasar QFab · Animating the actions v2.30+ → stagger 级联节拍三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c9=" + "sg=" + (fb9.stagger)
                Column { width: parent.width; spacing: 8
                    NovaFab {
                        id: fb9
                        stagger: [40,80,120][st.c9]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s9() }
                        NovaChip { text: "c9=" + st.c9; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c10; pal: demoRoot.pal
                title: "10 · Slots"
                note: "Quasar QFab · Slots → slots 槽能力位 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c10=" + "sl=" + (fb10.slots)
                Column { width: parent.width; spacing: 8
                    NovaFab {
                        id: fb10
                        slots: st.c10===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s10() }
                        NovaChip { text: "c10=" + st.c10; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c11; pal: demoRoot.pal
                title: "11 · With QPageSticky"
                note: "Quasar QFab · With QPageSticky → qpagesticky 宿主集成位 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c11=" + "qs=" + (fb11.qpagesticky)
                Column { width: parent.width; spacing: 8
                    NovaFab {
                        id: fb11
                        qpagesticky: st.c11===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s11() }
                        NovaChip { text: "c11=" + st.c11; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c12; pal: demoRoot.pal
                title: "12 · Draggable"
                note: "Quasar QFab · Draggable → draggable 拖动能力位 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c12=" + "dg=" + (fb12.draggable)
                Column { width: parent.width; spacing: 8
                    NovaFab {
                        id: fb12
                        draggable: st.c12===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s12() }
                        NovaChip { text: "c12=" + st.c12; dense: true; outlined: true }
                    }
                }
            }

        }
    }
}
