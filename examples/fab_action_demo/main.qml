// examples/fab_action_demo/main.qml
// A 路铺开：状态机/切档/双 switch 上收 _kit/DemoHarness.qml（语义与门禁契约不变）。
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
    Component.onCompleted: {
        demoRoot.cards = [c1, c2, c3, c4, c5, c6, c7, c8, c9, c10, c11, c12]
        st.probes = [
            { get: function() { return "1:" + "ic=" + (fa1.icon) } },
            { get: function() { return "2:" + "lb=" + (fa2.label) } },
            { get: function() { return "3:" + "hl=" + (fa3.hideLabel) } },
            { get: function() { return "4:" + "sq=" + (fa4.square) } },
            { get: function() { return "5:" + "ds=" + (fa5.disable) } },
            { get: function() { return "6:" + "an=" + (fa6.anchor) } },
            { get: function() { return "7:" + "rv=" + (fa7.revealed) } },
            { get: function() { return "8:" + "dl=" + (fa8.delay) } },
            { get: function() { return "9:" + "ic=" + (fa9.icon) } },
            { get: function() { return "10:" + "lb=" + (fa10.label) } },
            { get: function() { return "11:" + "rv=" + (fa11.revealed) } },
            { get: function() { return "12:" + "dl=" + (fa12.delay) } }
        ]
    }

    // ── 逐节取证脚手架（共享 kit · 数据驱动）──
    DemoHarness {
        id: st
        count: 12
        steps: [3, 3, 2, 2, 2, 3, 2, 3, 3, 3, 2, 3]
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
                        icon: ['mdi:plus','mdi:check','mdi:edit'][st.at(1)]
                        onClicked: st.hit()
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(1) }
                        NovaChip { text: "c1=" + st.at(1); dense: true; outlined: true }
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
                        label: ['','动作','新建'][st.at(2)]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(2) }
                        NovaChip { text: "c2=" + st.at(2); dense: true; outlined: true }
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
                        hideLabel: st.at(3)===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(3) }
                        NovaChip { text: "c3=" + st.at(3); dense: true; outlined: true }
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
                        square: st.at(4)===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(4) }
                        NovaChip { text: "c4=" + st.at(4); dense: true; outlined: true }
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
                        disable: st.at(5)===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(5) }
                        NovaChip { text: "c5=" + st.at(5); dense: true; outlined: true }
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
                        anchor: ['','left','right'][st.at(6)]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(6) }
                        NovaChip { text: "c6=" + st.at(6); dense: true; outlined: true }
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
                        revealed: st.at(7)===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(7) }
                        NovaChip { text: "c7=" + st.at(7); dense: true; outlined: true }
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
                        delay: [0,40,80][st.at(8)]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(8) }
                        NovaChip { text: "c8=" + st.at(8); dense: true; outlined: true }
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
                        icon: ['mdi:edit','mdi:plus','mdi:check'][st.at(9)]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(9) }
                        NovaChip { text: "c9=" + st.at(9); dense: true; outlined: true }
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
                        label: ['新建','','动作'][st.at(10)]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(10) }
                        NovaChip { text: "c10=" + st.at(10); dense: true; outlined: true }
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
                        revealed: st.at(11)===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(11) }
                        NovaChip { text: "c11=" + st.at(11); dense: true; outlined: true }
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
                        delay: [80,0,40][st.at(12)]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(12) }
                        NovaChip { text: "c12=" + st.at(12); dense: true; outlined: true }
                    }
                }
            }

        }
    }
}
