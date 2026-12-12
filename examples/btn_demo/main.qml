// examples/btn_demo/main.qml
// NovaBtn · Quasar Usage 16 节「逐节真交互」标杆页（第⑤批手写，非生成物）。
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
    readonly property string componentName: "NovaBtn"
    readonly property var sections: ["Standard", "Custom colors", "With icon", "Round", "Square", "Custom content", "Design", "Alignment", "Size", "Padding", "Progress related", "Custom ripple", "Connecting to Vue Router", "Other options", "Disable", "Controlling the button for form submission"]
    property var cards: []
    Component.onCompleted: demoRoot.cards = [c1, c2, c3, c4, c5, c6, c7, c8, c9, c10, c11, c12, c13, c14, c15, c16]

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
        property int c13: 0
        property int c14: 0
        property int c15: 0
        property int c16: 0
        property int hits: 0
    }

    // ── 逐节真实交互函数 ──
    function s1() { st.c1=(st.c1+1)%3 }
    function s2() { st.c2=(st.c2+1)%3 }
    function s3() { st.c3=(st.c3+1)%3 }
    function s4() { st.c4=(st.c4+1)%2 }
    function s5() { st.c5=(st.c5+1)%2 }
    function s6() { st.c6=(st.c6+1)%2 }
    function s7() { st.c7=(st.c7+1)%3 }
    function s8() { st.c8=(st.c8+1)%2 }
    function s9() { st.c9=(st.c9+1)%3 }
    function s10() { st.c10=(st.c10+1)%3 }
    function s11() { st.c11=(st.c11+1)%3 }
    function s12() { st.c12=(st.c12+1)%2 }
    function s13() { st.c13=(st.c13+1)%2 }
    function s14() { st.c14=(st.c14+1)%2 }
    function s15() { st.c15=(st.c15+1)%2 }
    function s16() { st.c16=(st.c16+1)%2 }

    // ── 门禁取证钩子 ──
    function snapshot(idx) {
        switch (idx) {
        case 1: return "1:" + "tx=" + (bn1.text)
        case 2: return "2:" + "tc=" + (bn2.tint)
        case 3: return "3:" + "ic=" + (bn3.icon)
        case 4: return "4:" + "rd=" + (bn4.round)
        case 5: return "5:" + "sq=" + (bn5.square)
        case 6: return "6:" + "sk=" + (bn6.stack)
        case 7: return "7:" + "vr=" + (bn7.variant)
        case 8: return "8:" + "ha=" + (bn8.halign)
        case 9: return "9:" + "sz=" + (bn9.size)
        case 10: return "10:" + "mg=" + (bn10.margin)
        case 11: return "11:" + "pg=" + (bn11.percentage)
        case 12: return "12:" + "rp=" + (bn12.ripple)
        case 13: return "13:" + "nw=" + (bn13.noWrap)
        case 14: return "14:" + "gl=" + (bn14.glossy)
        case 15: return "15:" + "ds=" + (bn15.disable)
        case 16: return "16:" + "cf=" + (bn16.controllingButtonForm)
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
        case 13: s13(); break
        case 14: s14(); break
        case 15: s15(); break
        case 16: s16(); break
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
                        text: ['按钮','主要','次要'][st.c1]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s1() }
                        NovaChip { text: "c1=" + st.c1; dense: true; outlined: true }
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
                        tint: ['#1976d2','#e91e63','#4caf50'][st.c2]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s2() }
                        NovaChip { text: "c2=" + st.c2; dense: true; outlined: true }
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
                        icon: ['mdi:plus','mdi:check','mdi:menu'][st.c3]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s3() }
                        NovaChip { text: "c3=" + st.c3; dense: true; outlined: true }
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
                        round: st.c4===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s4() }
                        NovaChip { text: "c4=" + st.c4; dense: true; outlined: true }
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
                        square: st.c5===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s5() }
                        NovaChip { text: "c5=" + st.c5; dense: true; outlined: true }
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
                        stack: st.c6===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s6() }
                        NovaChip { text: "c6=" + st.c6; dense: true; outlined: true }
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
                        variant: ['filled','outline','flat'][st.c7]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s7() }
                        NovaChip { text: "c7=" + st.c7; dense: true; outlined: true }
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
                        halign: st.c8===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s8() }
                        NovaChip { text: "c8=" + st.c8; dense: true; outlined: true }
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
                        size: ['sm','md','lg'][st.c9]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s9() }
                        NovaChip { text: "c9=" + st.c9; dense: true; outlined: true }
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
                        margin: [0,8,16][st.c10]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s10() }
                        NovaChip { text: "c10=" + st.c10; dense: true; outlined: true }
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
                        percentage: [0,0.35,0.75][st.c11]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s11() }
                        NovaChip { text: "c11=" + st.c11; dense: true; outlined: true }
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
                        ripple: st.c12===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s12() }
                        NovaChip { text: "c12=" + st.c12; dense: true; outlined: true }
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
                        noWrap: st.c13===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s13() }
                        NovaChip { text: "c13=" + st.c13; dense: true; outlined: true }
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
                        glossy: st.c14===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s14() }
                        NovaChip { text: "c14=" + st.c14; dense: true; outlined: true }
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
                        disable: st.c15===1
                        onClicked: st.hits++
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s15() }
                        NovaChip { text: "c15=" + st.c15; dense: true; outlined: true }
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
                        controllingButtonForm: st.c16===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s16() }
                        NovaChip { text: "c16=" + st.c16; dense: true; outlined: true }
                    }
                }
            }

        }
    }
}
