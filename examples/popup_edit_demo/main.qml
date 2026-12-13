// examples/popup_edit_demo/main.qml
// A 路铺开：状态机/切档/双 switch 上收 _kit/DemoHarness.qml（语义与门禁契约不变）。
// NovaPopupEdit · Quasar Usage 7 节「逐节真交互」标杆页（第④批续批手写，非生成物）。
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
    readonly property string componentName: "NovaPopupEdit"
    readonly property var sections: ["Standalone", "With QTable", "Customizing", "Persistent and with buttons", "The default slot", "Textarea / QEditor", "Validation"]
    property var cards: []
    Component.onCompleted: {
        demoRoot.cards = [c1, c2, c3, c4, c5, c6, c7]
        st.probes = [
            { get: function() { return "1:" + "sa=" + (pe1.standalone) } },
            { get: function() { return "2:" + "qt=" + (pe2.qtable) } },
            { get: function() { return "3:" + "t=" + (pe3.title) } },
            { get: function() { return "4:" + "b=" + (pe4.buttons) } },
            { get: function() { return "5:" + "s=" + (pe5.slot) + "/" + "n=" + (st.at(5)) } },
            { get: function() { return "6:" + "te=" + (pe6.textareaQeditor) } },
            { get: function() { return "7:" + "v=" + (pe7.validation) } }
        ]
    }

    // ── 逐节取证脚手架（共享 kit · 数据驱动）──
    DemoHarness {
        id: st
        count: 7
        steps: [2, 2, 3, 2, 2, 2, 2]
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
                    model: 7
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
                title: "01 · Standalone"
                note: "Quasar QPopupEdit · Standalone → standalone 宿主集成位切换读回。"
                status: "c1=" + "sa=" + (pe1.standalone)
                Column { width: parent.width; spacing: 8
                    NovaPopupEdit {
                        id: pe1
                        width: parent.width; height: 56
                        standalone: st.at(1)===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(1) }
                        NovaChip { text: "c1=" + st.at(1); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c2; pal: demoRoot.pal
                title: "02 · With QTable"
                note: "Quasar QPopupEdit · With QTable → qtable 宿主集成位切换读回（表格组合示例 Qt 侧由宿主接线）。"
                status: "c2=" + "qt=" + (pe2.qtable)
                Column { width: parent.width; spacing: 8
                    NovaPopupEdit {
                        id: pe2
                        width: parent.width; height: 56
                        qtable: st.at(2)===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(2) }
                        NovaChip { text: "c2=" + st.at(2); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c3; pal: demoRoot.pal
                title: "03 · Customizing"
                note: "Quasar QPopupEdit · Customizing → title/labelSet 可观测属性切档读回。"
                status: "c3=" + "t=" + (pe3.title)
                Column { width: parent.width; spacing: 8
                    NovaPopupEdit {
                        id: pe3
                        width: parent.width; height: 56
                        title: ['','Edit','Modify'][st.at(3)]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(3) }
                        NovaChip { text: "c3=" + st.at(3); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c4; pal: demoRoot.pal
                title: "04 · Persistent and with buttons"
                note: "Quasar QPopupEdit · Persistent and with buttons → buttons/autoSave 能力位切换读回。"
                status: "c4=" + "b=" + (pe4.buttons)
                Column { width: parent.width; spacing: 8
                    NovaPopupEdit {
                        id: pe4
                        width: parent.width; height: 56
                        buttons: st.at(4)===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(4) }
                        NovaChip { text: "c4=" + st.at(4); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c5; pal: demoRoot.pal
                title: "05 · The default slot"
                note: "Quasar QPopupEdit · The default slot → slot 集成位与状态位读回（Vue 默认槽 Qt 无 1:1）。"
                status: "c5=" + "s=" + (pe5.slot) + "/" + "n=" + (st.at(5))
                Column { width: parent.width; spacing: 8
                    NovaPopupEdit {
                        id: pe5
                        width: parent.width; height: 56
                        slot: st.at(5)===1 ? 'default' : null
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(5) }
                        NovaChip { text: "c5=" + st.at(5); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c6; pal: demoRoot.pal
                title: "06 · Textarea / QEditor"
                note: "Quasar QPopupEdit · Textarea / QEditor → textareaQeditor 能力位切换读回。"
                status: "c6=" + "te=" + (pe6.textareaQeditor)
                Column { width: parent.width; spacing: 8
                    NovaPopupEdit {
                        id: pe6
                        width: parent.width; height: 56
                        textareaQeditor: st.at(6)===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(6) }
                        NovaChip { text: "c6=" + st.at(6); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c7; pal: demoRoot.pal
                title: "07 · Validation"
                note: "Quasar QPopupEdit · Validation → validation 能力位切换读回。"
                status: "c7=" + "v=" + (pe7.validation)
                Column { width: parent.width; spacing: 8
                    NovaPopupEdit {
                        id: pe7
                        width: parent.width; height: 56
                        validation: st.at(7)===1 ? 'required' : ''
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(7) }
                        NovaChip { text: "c7=" + st.at(7); dense: true; outlined: true }
                    }
                }
            }

        }
    }
}
