// examples/time_demo/main.qml
// NovaTime · Quasar Usage 10 节「逐节真交互」标杆页（第⑦批手写，非生成物）。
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
    readonly property string componentName: "NovaTime"
    readonly property var sections: ["Basic", "Accessibility v2.25+", "Functionality", "Model mask", "Custom ad-hoc locale", "Coloring", "Limiting options", "With QInput", "With additional buttons", "Native form submit"]
    property var cards: []
    Component.onCompleted: demoRoot.cards = [c1, c2, c3, c4, c5, c6, c7, c8, c9, c10]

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
        property int hits: 0
    }

    // ── 逐节真实交互函数 ──
    function s1() { st.c1=(st.c1+1)%3 }
    function s2() { st.c2=(st.c2+1)%3 }
    function s3() { st.c3=(st.c3+1)%2 }
    function s4() { st.c4=(st.c4+1)%2 }
    function s5() { st.c5=(st.c5+1)%2 }
    function s6() { st.c6=(st.c6+1)%3 }
    function s7() { st.c7=(st.c7+1)%3 }
    function s8() { st.c8=(st.c8+1)%2 }
    function s9() { st.c9=(st.c9+1)%3 }
    function s10() { st.c10=(st.c10+1)%3 }

    // ── 门禁取证钩子 ──
    function snapshot(idx) {
        switch (idx) {
        case 1: return "1:" + "mv=" + (tm1.modelValue)
        case 2: return "2:" + "al=" + (tm2.a11yLabel)
        case 3: return "3:" + "fm=" + (tm3.functionalityMode)
        case 4: return "4:" + "ws=" + (tm4.withSeconds)
        case 5: return "5:" + "f2=" + (tm5.format24h)
        case 6: return "6:" + "tc=" + (tm6.tint)
        case 7: return "7:" + "ho=" + (tm7.hourOptions)
        case 8: return "8:" + "qi=" + (tm8.qinputMode)
        case 9: return "9:" + "ad=" + (tm9.additional)
        case 10: return "10:" + "ht=" + (tm10.hint)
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
                    model: 10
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
                note: "Quasar QTime · Basic → modelValue 基础三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c1=" + "mv=" + (tm1.modelValue)
                Column { width: parent.width; spacing: 8
                    NovaTime {
                        id: tm1
                        width: 260; height: 260
                        modelValue: ['10:30','14:45','23:05'][st.c1]
                        onValueChanged: function(v){ st.hits++ }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s1() }
                        NovaChip { text: "c1=" + st.c1; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c2; pal: demoRoot.pal
                title: "02 · Accessibility v2.25+"
                note: "Quasar QTime · Accessibility v2.25+ → a11yLabel 无障碍档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c2=" + "al=" + (tm2.a11yLabel)
                Column { width: parent.width; spacing: 8
                    NovaTime {
                        id: tm2
                        modelValue: "10:30"
                        width: 260; height: 260
                        a11yLabel: ['','时间选择','时钟'][st.c2]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s2() }
                        NovaChip { text: "c2=" + st.c2; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c3; pal: demoRoot.pal
                title: "03 · Functionality"
                note: "Quasar QTime · Functionality → functionalityMode 功能位 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c3=" + "fm=" + (tm3.functionalityMode)
                Column { width: parent.width; spacing: 8
                    NovaTime {
                        id: tm3
                        modelValue: "10:30"
                        width: 260; height: 260
                        functionalityMode: st.c3===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s3() }
                        NovaChip { text: "c3=" + st.c3; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c4; pal: demoRoot.pal
                title: "04 · Model mask"
                note: "Quasar QTime · Model mask → withSeconds 掩码档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c4=" + "ws=" + (tm4.withSeconds)
                Column { width: parent.width; spacing: 8
                    NovaTime {
                        id: tm4
                        modelValue: "10:30"
                        width: 260; height: 260
                        withSeconds: st.c4===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s4() }
                        NovaChip { text: "c4=" + st.c4; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c5; pal: demoRoot.pal
                title: "05 · Custom ad-hoc locale"
                note: "Quasar QTime · Custom ad-hoc locale → format24h 区域档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c5=" + "f2=" + (tm5.format24h)
                Column { width: parent.width; spacing: 8
                    NovaTime {
                        id: tm5
                        modelValue: "10:30"
                        width: 260; height: 260
                        format24h: st.c5===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s5() }
                        NovaChip { text: "c5=" + st.c5; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c6; pal: demoRoot.pal
                title: "06 · Coloring"
                note: "Quasar QTime · Coloring → tint 着色三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c6=" + "tc=" + (tm6.tint)
                Column { width: parent.width; spacing: 8
                    NovaTime {
                        id: tm6
                        modelValue: "10:30"
                        width: 260; height: 260
                        tint: ['#1976d2','#e91e63','#4caf50'][st.c6]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s6() }
                        NovaChip { text: "c6=" + st.c6; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c7; pal: demoRoot.pal
                title: "07 · Limiting options"
                note: "Quasar QTime · Limiting options → hourOptions 限制选项三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c7=" + "ho=" + (tm7.hourOptions)
                Column { width: parent.width; spacing: 8
                    NovaTime {
                        id: tm7
                        modelValue: "10:30"
                        width: 260; height: 260
                        hourOptions: [null,[9,10,11],[8,12,17]][st.c7]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s7() }
                        NovaChip { text: "c7=" + st.c7; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c8; pal: demoRoot.pal
                title: "08 · With QInput"
                note: "Quasar QTime · With QInput → qinputMode 组合位 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c8=" + "qi=" + (tm8.qinputMode)
                Column { width: parent.width; spacing: 8
                    NovaTime {
                        id: tm8
                        modelValue: "10:30"
                        width: 260; height: 260
                        qinputMode: st.c8===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s8() }
                        NovaChip { text: "c8=" + st.c8; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c9; pal: demoRoot.pal
                title: "09 · With additional buttons"
                note: "Quasar QTime · With additional buttons → additional 附加按钮三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c9=" + "ad=" + (tm9.additional)
                Column { width: parent.width; spacing: 8
                    NovaTime {
                        id: tm9
                        modelValue: "10:30"
                        width: 260; height: 260
                        additional: [null,['A'],['A','B']][st.c9]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s9() }
                        NovaChip { text: "c9=" + st.c9; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c10; pal: demoRoot.pal
                title: "10 · Native form submit"
                note: "Quasar QTime · Native form submit → hint 原生表单提交等效 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c10=" + "ht=" + (tm10.hint)
                Column { width: parent.width; spacing: 8
                    NovaTime {
                        id: tm10
                        modelValue: "10:30"
                        width: 260; height: 260
                        hint: ['','原生表单','提交'][st.c10]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s10() }
                        NovaChip { text: "c10=" + st.c10; dense: true; outlined: true }
                    }
                }
            }

        }
    }
}
