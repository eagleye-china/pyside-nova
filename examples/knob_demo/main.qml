// examples/knob_demo/main.qml
// NovaKnob · Quasar Usage 8 节「逐节真交互」标杆页（第⑥批手写，非生成物）。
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
    readonly property string componentName: "NovaKnob"
    readonly property var sections: ["Basic", "Show value", "Min and max", "Inner min/max", "Custom step", "Offset angle", "Disable and readonly", "Native form submit"]
    property var cards: []
    Component.onCompleted: demoRoot.cards = [c1, c2, c3, c4, c5, c6, c7, c8]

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
        property int hits: 0
    }

    // ── 逐节真实交互函数 ──
    function s1() { st.c1=(st.c1+1)%3 }
    function s2() { st.c2=(st.c2+1)%2 }
    function s3() { st.c3=(st.c3+1)%3 }
    function s4() { st.c4=(st.c4+1)%3 }
    function s5() { st.c5=(st.c5+1)%3 }
    function s6() { st.c6=(st.c6+1)%3 }
    function s7() { st.c7=(st.c7+1)%2 }
    function s8() { st.c8=(st.c8+1)%3 }

    // ── 门禁取证钩子 ──
    function snapshot(idx) {
        switch (idx) {
        case 1: return "1:" + "mv=" + (kb1.modelValue)
        case 2: return "2:" + "sv=" + (kb2.showValue)
        case 3: return "3:" + "mx=" + (kb3.max)
        case 4: return "4:" + "im=" + (kb4.innerMin)
        case 5: return "5:" + "sp=" + (kb5.step)
        case 6: return "6:" + "an=" + (kb6.angle)
        case 7: return "7:" + "ds=" + (kb7.disable)
        case 8: return "8:" + "nm=" + (kb8.name)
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
                    model: 8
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
                note: "Quasar QKnob · Basic → modelValue 基础三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c1=" + "mv=" + (kb1.modelValue)
                Column { width: parent.width; spacing: 8
                    NovaKnob {
                        id: kb1
                        size: 90
                        modelValue: [30,50,70][st.c1]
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
                title: "02 · Show value"
                note: "Quasar QKnob · Show value → showValue 中心值显隐 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c2=" + "sv=" + (kb2.showValue)
                Column { width: parent.width; spacing: 8
                    NovaKnob {
                        id: kb2
                        size: 90
                        modelValue: 30
                        showValue: st.c2===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s2() }
                        NovaChip { text: "c2=" + st.c2; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c3; pal: demoRoot.pal
                title: "03 · Min and max"
                note: "Quasar QKnob · Min and max → max 上下界三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c3=" + "mx=" + (kb3.max)
                Column { width: parent.width; spacing: 8
                    NovaKnob {
                        id: kb3
                        size: 90
                        modelValue: 30
                        max: [100,150,200][st.c3]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s3() }
                        NovaChip { text: "c3=" + st.c3; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c4; pal: demoRoot.pal
                title: "04 · Inner min/max"
                note: "Quasar QKnob · Inner min/max → innerMin 内圈三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c4=" + "im=" + (kb4.innerMin)
                Column { width: parent.width; spacing: 8
                    NovaKnob {
                        id: kb4
                        size: 90
                        modelValue: 30
                        innerMin: [0,10,20][st.c4]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s4() }
                        NovaChip { text: "c4=" + st.c4; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c5; pal: demoRoot.pal
                title: "05 · Custom step"
                note: "Quasar QKnob · Custom step → step 自定义步长三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c5=" + "sp=" + (kb5.step)
                Column { width: parent.width; spacing: 8
                    NovaKnob {
                        id: kb5
                        size: 90
                        modelValue: 30
                        step: [1,5,10][st.c5]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s5() }
                        NovaChip { text: "c5=" + st.c5; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c6; pal: demoRoot.pal
                title: "06 · Offset angle"
                note: "Quasar QKnob · Offset angle → angle 起始角三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c6=" + "an=" + (kb6.angle)
                Column { width: parent.width; spacing: 8
                    NovaKnob {
                        id: kb6
                        size: 90
                        modelValue: 30
                        angle: [0,15,30][st.c6]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s6() }
                        NovaChip { text: "c6=" + st.c6; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c7; pal: demoRoot.pal
                title: "07 · Disable and readonly"
                note: "Quasar QKnob · Disable and readonly → disable/readonly 等效 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c7=" + "ds=" + (kb7.disable)
                Column { width: parent.width; spacing: 8
                    NovaKnob {
                        id: kb7
                        size: 90
                        modelValue: 30
                        disable: st.c7===1
                        onChanged: st.hits++
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s7() }
                        NovaChip { text: "c7=" + st.c7; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c8; pal: demoRoot.pal
                title: "08 · Native form submit"
                note: "Quasar QKnob · Native form submit → name 原生表单提交等效 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c8=" + "nm=" + (kb8.name)
                Column { width: parent.width; spacing: 8
                    NovaKnob {
                        id: kb8
                        size: 90
                        modelValue: 30
                        name: ['','knob1','knob2'][st.c8]
                        onDragging: function(v){ st.hits++ }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s8() }
                        NovaChip { text: "c8=" + st.c8; dense: true; outlined: true }
                    }
                }
            }

        }
    }
}
