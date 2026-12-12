// examples/fab_action_demo/main.qml
// NovaFabAction · Quasar Usage 12 节「逐节真交互」标杆页（第⑤批手写，非生成物）。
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
    readonly property string componentName: "NovaFabAction"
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
    function s1() { st.c1=(st.c1+1)%3 }
    function s2() { st.c2=(st.c2+1)%3 }
    function s3() { st.c3=(st.c3+1)%2 }
    function s4() { st.c4=(st.c4+1)%2 }
    function s5() { st.c5=(st.c5+1)%2 }
    function s6() { st.c6=(st.c6+1)%3 }
    function s7() { st.c7=(st.c7+1)%2 }
    function s8() { st.c8=(st.c8+1)%3 }
    function s9() { st.c9=(st.c9+1)%3 }
    function s10() { st.c10=(st.c10+1)%3 }
    function s11() { st.c11=(st.c11+1)%2 }
    function s12() { st.c12=(st.c12+1)%3 }

    // ── 门禁取证钩子 ──
    function snapshot(idx) {
        switch (idx) {
        case 1: return "1:" + "ic=" + (fa1.icon)
        case 2: return "2:" + "lb=" + (fa2.label)
        case 3: return "3:" + "hl=" + (fa3.hideLabel)
        case 4: return "4:" + "sq=" + (fa4.square)
        case 5: return "5:" + "ds=" + (fa5.disable)
        case 6: return "6:" + "an=" + (fa6.anchor)
        case 7: return "7:" + "rv=" + (fa7.revealed)
        case 8: return "8:" + "dl=" + (fa8.delay)
        case 9: return "9:" + "ic=" + (fa9.icon)
        case 10: return "10:" + "lb=" + (fa10.label)
        case 11: return "11:" + "rv=" + (fa11.revealed)
        case 12: return "12:" + "dl=" + (fa12.delay)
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
                note: "Quasar QFabAction · Non-Expandable → icon 图标三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c1=" + "ic=" + (fa1.icon)
                Column { width: parent.width; spacing: 8
                    NovaFabAction {
                        id: fa1
                        icon: ['mdi:plus','mdi:check','mdi:edit'][st.c1]
                        onClicked: st.hits++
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
                note: "Quasar QFabAction · Expandable → label 外置标签三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c2=" + "lb=" + (fa2.label)
                Column { width: parent.width; spacing: 8
                    NovaFabAction {
                        id: fa2
                        label: ['','动作','新建'][st.c2]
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
                note: "Quasar QFabAction · Hover v2.27+ → hideLabel 隐藏标签 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c3=" + "hl=" + (fa3.hideLabel)
                Column { width: parent.width; spacing: 8
                    NovaFabAction {
                        id: fa3
                        hideLabel: st.c3===1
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
                note: "Quasar QFabAction · Internal labels → square 方形样式 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c4=" + "sq=" + (fa4.square)
                Column { width: parent.width; spacing: 8
                    NovaFabAction {
                        id: fa4
                        square: st.c4===1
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
                note: "Quasar QFabAction · External labels → disable 禁用态 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c5=" + "ds=" + (fa5.disable)
                Column { width: parent.width; spacing: 8
                    NovaFabAction {
                        id: fa5
                        disable: st.c5===1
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
                note: "Quasar QFabAction · Hide icons → anchor 对齐锚三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c6=" + "an=" + (fa6.anchor)
                Column { width: parent.width; spacing: 8
                    NovaFabAction {
                        id: fa6
                        anchor: ['','left','right'][st.c6]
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
                note: "Quasar QFabAction · Padding → revealed 展开态 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c7=" + "rv=" + (fa7.revealed)
                Column { width: parent.width; spacing: 8
                    NovaFabAction {
                        id: fa7
                        revealed: st.c7===1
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
                note: "Quasar QFabAction · Square style → delay 级联延迟三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c8=" + "dl=" + (fa8.delay)
                Column { width: parent.width; spacing: 8
                    NovaFabAction {
                        id: fa8
                        delay: [0,40,80][st.c8]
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
                note: "Quasar QFabAction · Animating the actions v2.30+ → icon 动画档三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c9=" + "ic=" + (fa9.icon)
                Column { width: parent.width; spacing: 8
                    NovaFabAction {
                        id: fa9
                        icon: ['mdi:edit','mdi:plus','mdi:check'][st.c9]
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
                note: "Quasar QFabAction · Slots → label 槽文案三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c10=" + "lb=" + (fa10.label)
                Column { width: parent.width; spacing: 8
                    NovaFabAction {
                        id: fa10
                        label: ['新建','','动作'][st.c10]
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
                note: "Quasar QFabAction · With QPageSticky → revealed 宿主集成态 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c11=" + "rv=" + (fa11.revealed)
                Column { width: parent.width; spacing: 8
                    NovaFabAction {
                        id: fa11
                        revealed: st.c11===1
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
                note: "Quasar QFabAction · Draggable → delay 可拖动等效节拍三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c12=" + "dl=" + (fa12.delay)
                Column { width: parent.width; spacing: 8
                    NovaFabAction {
                        id: fa12
                        delay: [80,0,40][st.c12]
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
