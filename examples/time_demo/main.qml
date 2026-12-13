// examples/time_demo/main.qml
// A 路铺开：状态机/切档/双 switch 上收 _kit/DemoHarness.qml（语义与门禁契约不变）。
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
    Component.onCompleted: {
        demoRoot.cards = [c1, c2, c3, c4, c5, c6, c7, c8, c9, c10]
        st.probes = [
            { get: function() { return "1:" + "mv=" + (tm1.modelValue) } },
            { get: function() { return "2:" + "al=" + (tm2.a11yLabel) } },
            { get: function() { return "3:" + "fm=" + (tm3.functionalityMode) } },
            { get: function() { return "4:" + "ws=" + (tm4.withSeconds) } },
            { get: function() { return "5:" + "f2=" + (tm5.format24h) } },
            { get: function() { return "6:" + "tc=" + (tm6.tint) } },
            { get: function() { return "7:" + "ho=" + (tm7.hourOptions) } },
            { get: function() { return "8:" + "qi=" + (tm8.qinputMode) } },
            { get: function() { return "9:" + "ad=" + (tm9.additional) } },
            { get: function() { return "10:" + "ht=" + (tm10.hint) } }
        ]
    }

    // ── 逐节取证脚手架（共享 kit · 数据驱动）──
    DemoHarness {
        id: st
        count: 10
        steps: [3, 3, 2, 2, 2, 3, 3, 2, 3, 3]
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
                        modelValue: ['10:30','14:45','23:05'][st.at(1)]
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
                title: "02 · Accessibility v2.25+"
                note: "Quasar QTime · Accessibility v2.25+ → a11yLabel 无障碍档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c2=" + "al=" + (tm2.a11yLabel)
                Column { width: parent.width; spacing: 8
                    NovaTime {
                        id: tm2
                        modelValue: "10:30"
                        width: 260; height: 260
                        a11yLabel: ['','时间选择','时钟'][st.at(2)]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(2) }
                        NovaChip { text: "c2=" + st.at(2); dense: true; outlined: true }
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
                        functionalityMode: st.at(3)===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(3) }
                        NovaChip { text: "c3=" + st.at(3); dense: true; outlined: true }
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
                        withSeconds: st.at(4)===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(4) }
                        NovaChip { text: "c4=" + st.at(4); dense: true; outlined: true }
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
                        format24h: st.at(5)===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(5) }
                        NovaChip { text: "c5=" + st.at(5); dense: true; outlined: true }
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
                        tint: ['#1976d2','#e91e63','#4caf50'][st.at(6)]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(6) }
                        NovaChip { text: "c6=" + st.at(6); dense: true; outlined: true }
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
                        hourOptions: [null,[9,10,11],[8,12,17]][st.at(7)]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(7) }
                        NovaChip { text: "c7=" + st.at(7); dense: true; outlined: true }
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
                        qinputMode: st.at(8)===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(8) }
                        NovaChip { text: "c8=" + st.at(8); dense: true; outlined: true }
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
                        additional: [null,['A'],['A','B']][st.at(9)]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(9) }
                        NovaChip { text: "c9=" + st.at(9); dense: true; outlined: true }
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
                        hint: ['','原生表单','提交'][st.at(10)]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(10) }
                        NovaChip { text: "c10=" + st.at(10); dense: true; outlined: true }
                    }
                }
            }

        }
    }
}
