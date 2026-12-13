// examples/knob_demo/main.qml
// A 路铺开：状态机/切档/双 switch 上收 _kit/DemoHarness.qml（语义与门禁契约不变）。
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
    Component.onCompleted: {
        demoRoot.cards = [c1, c2, c3, c4, c5, c6, c7, c8]
        st.probes = [
            { get: function() { return "1:" + "mv=" + (kb1.modelValue) } },
            { get: function() { return "2:" + "sv=" + (kb2.showValue) } },
            { get: function() { return "3:" + "mx=" + (kb3.max) } },
            { get: function() { return "4:" + "im=" + (kb4.innerMin) } },
            { get: function() { return "5:" + "sp=" + (kb5.step) } },
            { get: function() { return "6:" + "an=" + (kb6.angle) } },
            { get: function() { return "7:" + "ds=" + (kb7.disable) } },
            { get: function() { return "8:" + "nm=" + (kb8.name) } }
        ]
    }

    // ── 逐节取证脚手架（共享 kit · 数据驱动）──
    DemoHarness {
        id: st
        count: 8
        steps: [3, 2, 3, 3, 3, 3, 2, 3]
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
                        modelValue: [30,50,70][st.at(1)]
                        onValueChanged: function(v){ st.hit() }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(1) }
                        NovaChip { text: "c1=" + st.at(1); dense: true; outlined: true }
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
                        showValue: st.at(2)===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(2) }
                        NovaChip { text: "c2=" + st.at(2); dense: true; outlined: true }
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
                        max: [100,150,200][st.at(3)]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(3) }
                        NovaChip { text: "c3=" + st.at(3); dense: true; outlined: true }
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
                        innerMin: [0,10,20][st.at(4)]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(4) }
                        NovaChip { text: "c4=" + st.at(4); dense: true; outlined: true }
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
                        step: [1,5,10][st.at(5)]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(5) }
                        NovaChip { text: "c5=" + st.at(5); dense: true; outlined: true }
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
                        angle: [0,15,30][st.at(6)]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(6) }
                        NovaChip { text: "c6=" + st.at(6); dense: true; outlined: true }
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
                        disable: st.at(7)===1
                        onChanged: st.hit()
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(7) }
                        NovaChip { text: "c7=" + st.at(7); dense: true; outlined: true }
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
                        name: ['','knob1','knob2'][st.at(8)]
                        onDragging: function(v){ st.hit() }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(8) }
                        NovaChip { text: "c8=" + st.at(8); dense: true; outlined: true }
                    }
                }
            }

        }
    }
}
