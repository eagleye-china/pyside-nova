// examples/btn_demo/main.qml
// NovaBtn · Quasar Usage 16 节「逐节真交互」标杆页（第⑤批手写，非生成物）。
// 规格：每节 = 真实组件实例 + 可操作控件 + 状态行可见反馈 + signal 接线；
//   页级 snapshot(idx)/exercise(idx) 供门禁真机逐节取证，演练按钮与 exercise 同路径。
// A 路「脚手架上收」单页试点：状态位 / 切档函数 / 双 switch 移到 _kit/DemoHarness.qml，
//   本页只留 steps 档位表、probes 读回表与两行转发；门禁契约与逐节语义不变。
// qmllint disable unqualified missing-property
import QtQuick
import Nova.Services
import Nova.Controls
import "../_kit"

Item {
    id: demoRoot
    property var pal: null
    readonly property string componentName: "NovaBtn"
    readonly property var sections: ["Standard", "Custom colors", "With icon", "Round", "Square", "Custom content", "Design", "Alignment", "Size", "Padding", "Progress related", "Custom ripple", "Connecting to Vue Router", "Other options", "Disable", "Controlling the button for form submission"]
    property var cards: []
    Component.onCompleted: {
        demoRoot.cards = [c1, c2, c3, c4, c5, c6, c7, c8, c9, c10, c11, c12, c13, c14, c15, c16]
        st.probes = [
            { tag: "tx", obj: bn1,  prop: "text" },
            { tag: "tc", obj: bn2,  prop: "tint" },
            { tag: "ic", obj: bn3,  prop: "icon" },
            { tag: "rd", obj: bn4,  prop: "round" },
            { tag: "sq", obj: bn5,  prop: "square" },
            { tag: "sk", obj: bn6,  prop: "stack" },
            { tag: "vr", obj: bn7,  prop: "variant" },
            { tag: "ha", obj: bn8,  prop: "halign" },
            { tag: "sz", obj: bn9,  prop: "size" },
            { tag: "mg", obj: bn10, prop: "margin" },
            { tag: "pg", obj: bn11, prop: "percentage" },
            { tag: "rp", obj: bn12, prop: "ripple" },
            { tag: "nw", obj: bn13, prop: "noWrap" },
            { tag: "gl", obj: bn14, prop: "glossy" },
            { tag: "ds", obj: bn15, prop: "disable" },
            { tag: "cf", obj: bn16, prop: "controllingButtonForm" }
        ]
    }

    // ── 逐节取证脚手架（共享 kit · 数据驱动）──
    // steps：每节档位数；probes：每节读回目标，子项 id 就绪后于 onCompleted 注入。
    DemoHarness {
        id: st
        count: 16
        steps: [3, 3, 3, 2, 2, 2, 3, 2, 3, 3, 3, 2, 2, 2, 2, 2]
    }

    // ── 门禁取证契约（页级两行转发，静态检查与 qeval 路径均不变）──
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
                    model: 16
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
                title: "01 · Standard"
                note: "Quasar QBtn · Standard → text 三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c1=" + "tx=" + (bn1.text)
                Column { width: parent.width; spacing: 8
                    NovaBtn {
                        id: bn1
                        text: ['按钮','主要','次要'][st.at(1)]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(1) }
                        NovaChip { text: "c1=" + st.at(1); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c2; pal: demoRoot.pal
                title: "02 · Custom colors"
                note: "Quasar QBtn · Custom colors → tint 自定义色三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c2=" + "tc=" + (bn2.tint)
                Column { width: parent.width; spacing: 8
                    NovaBtn {
                        id: bn2
                        text: '按钮'
                        tint: ['#1976d2','#e91e63','#4caf50'][st.at(2)]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(2) }
                        NovaChip { text: "c2=" + st.at(2); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c3; pal: demoRoot.pal
                title: "03 · With icon"
                note: "Quasar QBtn · With icon → icon 图标三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c3=" + "ic=" + (bn3.icon)
                Column { width: parent.width; spacing: 8
                    NovaBtn {
                        id: bn3
                        text: '按钮'
                        icon: ['mdi:plus','mdi:check','mdi:menu'][st.at(3)]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(3) }
                        NovaChip { text: "c3=" + st.at(3); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c4; pal: demoRoot.pal
                title: "04 · Round"
                note: "Quasar QBtn · Round → round 圆形开关 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c4=" + "rd=" + (bn4.round)
                Column { width: parent.width; spacing: 8
                    NovaBtn {
                        id: bn4
                        text: '按钮'
                        round: st.at(4)===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(4) }
                        NovaChip { text: "c4=" + st.at(4); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c5; pal: demoRoot.pal
                title: "05 · Square"
                note: "Quasar QBtn · Square → square 方形能力位 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c5=" + "sq=" + (bn5.square)
                Column { width: parent.width; spacing: 8
                    NovaBtn {
                        id: bn5
                        text: '按钮'
                        square: st.at(5)===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(5) }
                        NovaChip { text: "c5=" + st.at(5); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c6; pal: demoRoot.pal
                title: "06 · Custom content"
                note: "Quasar QBtn · Custom content → stack 自定义内容排布 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c6=" + "sk=" + (bn6.stack)
                Column { width: parent.width; spacing: 8
                    NovaBtn {
                        id: bn6
                        text: '按钮'
                        stack: st.at(6)===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(6) }
                        NovaChip { text: "c6=" + st.at(6); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c7; pal: demoRoot.pal
                title: "07 · Design"
                note: "Quasar QBtn · Design → variant 设计档三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c7=" + "vr=" + (bn7.variant)
                Column { width: parent.width; spacing: 8
                    NovaBtn {
                        id: bn7
                        text: '按钮'
                        variant: ['filled','outline','flat'][st.at(7)]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(7) }
                        NovaChip { text: "c7=" + st.at(7); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c8; pal: demoRoot.pal
                title: "08 · Alignment"
                note: "Quasar QBtn · Alignment → halign 对齐能力位 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c8=" + "ha=" + (bn8.halign)
                Column { width: parent.width; spacing: 8
                    NovaBtn {
                        id: bn8
                        text: '按钮'
                        halign: st.at(8)===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(8) }
                        NovaChip { text: "c8=" + st.at(8); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c9; pal: demoRoot.pal
                title: "09 · Size"
                note: "Quasar QBtn · Size → size 三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c9=" + "sz=" + (bn9.size)
                Column { width: parent.width; spacing: 8
                    NovaBtn {
                        id: bn9
                        text: '按钮'
                        size: ['sm','md','lg'][st.at(9)]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(9) }
                        NovaChip { text: "c9=" + st.at(9); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c10; pal: demoRoot.pal
                title: "10 · Padding"
                note: "Quasar QBtn · Padding → margin 内边距三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c10=" + "mg=" + (bn10.margin)
                Column { width: parent.width; spacing: 8
                    NovaBtn {
                        id: bn10
                        text: '按钮'
                        margin: [0,8,16][st.at(10)]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(10) }
                        NovaChip { text: "c10=" + st.at(10); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c11; pal: demoRoot.pal
                title: "11 · Progress related"
                note: "Quasar QBtn · Progress related → percentage 进度三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c11=" + "pg=" + (bn11.percentage)
                Column { width: parent.width; spacing: 8
                    NovaBtn {
                        id: bn11
                        text: '按钮'
                        percentage: [0,0.35,0.75][st.at(11)]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(11) }
                        NovaChip { text: "c11=" + st.at(11); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c12; pal: demoRoot.pal
                title: "12 · Custom ripple"
                note: "Quasar QBtn · Custom ripple → ripple 波纹能力位 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c12=" + "rp=" + (bn12.ripple)
                Column { width: parent.width; spacing: 8
                    NovaBtn {
                        id: bn12
                        text: '按钮'
                        ripple: st.at(12)===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(12) }
                        NovaChip { text: "c12=" + st.at(12); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c13; pal: demoRoot.pal
                title: "13 · Connecting to Vue Router"
                note: "Quasar QBtn · Connecting to Vue Router → noWrap 路由文案等效位 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c13=" + "nw=" + (bn13.noWrap)
                Column { width: parent.width; spacing: 8
                    NovaBtn {
                        id: bn13
                        text: '按钮'
                        noWrap: st.at(13)===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(13) }
                        NovaChip { text: "c13=" + st.at(13); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c14; pal: demoRoot.pal
                title: "14 · Other options"
                note: "Quasar QBtn · Other options → glossy 其他选项档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c14=" + "gl=" + (bn14.glossy)
                Column { width: parent.width; spacing: 8
                    NovaBtn {
                        id: bn14
                        text: '按钮'
                        glossy: st.at(14)===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(14) }
                        NovaChip { text: "c14=" + st.at(14); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c15; pal: demoRoot.pal
                title: "15 · Disable"
                note: "Quasar QBtn · Disable → disable 禁用态 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c15=" + "ds=" + (bn15.disable)
                Column { width: parent.width; spacing: 8
                    NovaBtn {
                        id: bn15
                        text: '按钮'
                        disable: st.at(15)===1
                        onClicked: st.hit()
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(15) }
                        NovaChip { text: "c15=" + st.at(15); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c16; pal: demoRoot.pal
                title: "16 · Controlling the button for form submission"
                note: "Quasar QBtn · Controlling the button for form submission → controllingButtonForm 宿主集成位 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c16=" + "cf=" + (bn16.controllingButtonForm)
                Column { width: parent.width; spacing: 8
                    NovaBtn {
                        id: bn16
                        text: '按钮'
                        controllingButtonForm: st.at(16)===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(16) }
                        NovaChip { text: "c16=" + st.at(16); dense: true; outlined: true }
                    }
                }
            }

        }
    }
}
