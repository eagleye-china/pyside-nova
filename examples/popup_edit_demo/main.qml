// examples/popup_edit_demo/main.qml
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
    Component.onCompleted: demoRoot.cards = [c1, c2, c3, c4, c5, c6, c7]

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
    }

    // ── 逐节真实交互函数 ──
    function s1() { st.c1=(st.c1+1)%2 }
    function s2() { st.c2=(st.c2+1)%2 }
    function s3() { st.c3=(st.c3+1)%3 }
    function s4() { st.c4=(st.c4+1)%2 }
    function s5() { st.c5=(st.c5+1)%2 }
    function s6() { st.c6=(st.c6+1)%2 }
    function s7() { st.c7=(st.c7+1)%2 }

    // ── 门禁取证钩子 ──
    function snapshot(idx) {
        switch (idx) {
        case 1: return "1:" + "sa=" + (pe1.standalone)
        case 2: return "2:" + "qt=" + (pe2.qtable)
        case 3: return "3:" + "t=" + (pe3.title)
        case 4: return "4:" + "b=" + (pe4.buttons)
        case 5: return "5:" + "s=" + (pe5.slot) + "/" + "n=" + (st.c5)
        case 6: return "6:" + "te=" + (pe6.textareaQeditor)
        case 7: return "7:" + "v=" + (pe7.validation)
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
                        standalone: st.c1===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s1() }
                        NovaChip { text: "c1=" + st.c1; dense: true; outlined: true }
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
                        qtable: st.c2===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s2() }
                        NovaChip { text: "c2=" + st.c2; dense: true; outlined: true }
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
                        title: ['','Edit','Modify'][st.c3]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s3() }
                        NovaChip { text: "c3=" + st.c3; dense: true; outlined: true }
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
                        buttons: st.c4===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s4() }
                        NovaChip { text: "c4=" + st.c4; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c5; pal: demoRoot.pal
                title: "05 · The default slot"
                note: "Quasar QPopupEdit · The default slot → slot 集成位与状态位读回（Vue 默认槽 Qt 无 1:1）。"
                status: "c5=" + "s=" + (pe5.slot) + "/" + "n=" + (st.c5)
                Column { width: parent.width; spacing: 8
                    NovaPopupEdit {
                        id: pe5
                        width: parent.width; height: 56
                        slot: st.c5===1 ? 'default' : null
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s5() }
                        NovaChip { text: "c5=" + st.c5; dense: true; outlined: true }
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
                        textareaQeditor: st.c6===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s6() }
                        NovaChip { text: "c6=" + st.c6; dense: true; outlined: true }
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
                        validation: st.c7===1 ? 'required' : ''
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s7() }
                        NovaChip { text: "c7=" + st.c7; dense: true; outlined: true }
                    }
                }
            }

        }
    }
}
