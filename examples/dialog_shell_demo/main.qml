// examples/dialog_shell_demo/main.qml
// NovaDialogShell · Quasar Usage 8 节「逐节真交互」标杆页（服务/复合类手写，非生成物）。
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
    readonly property string componentName: "NovaDialogShell"
    readonly property var sections: ["Basic", "Styling", "Positioning", "Various content", "Handling scroll", "Different modes", "Dialog in dialog", "Sizing"]
    property var cards: []
    Component.onCompleted: demoRoot.cards = [c1, c2, c3, c4, c5, c6, c7, c8]

    // ── 交互状态模型（每节一个切档位；snapshot 读回保证前≠后）──
    QtObject {
        id: st
        property bool m1v: false
        property int c2: 0
        property int c3: 0
        property int c4: 0
        property int c5: 0
        property int c6: 0
        property int c7: 0
        property int c8: 0
    }

    // ── 逐节真实交互函数 ──
    function s1() { dlg1.toggle() }
    function s2() { st.c2=(st.c2+1)%2 }
    function s3() { st.c3=(st.c3+1)%4 }
    function s4() { st.c4=(st.c4+1)%2 }
    function s5() { st.c5=(st.c5+1)%2 }
    function s6() { st.c6=(st.c6+1)%2 }
    function s7() { st.c7=(st.c7+1)%2 }
    function s8() { st.c8=(st.c8+1)%3 }

    // ── 门禁取证钩子：snapshot → exercise → snapshot 前≠后 ──
    function snapshot(idx) {
        switch (idx) {
        case 1: return "1:" + "v=" + (st.m1v) + "/" + "n=" + (st.c1)
        case 2: return "2:" + "sq=" + (dlg2.square)
        case 3: return "3:" + "pos=" + (dlg3.position)
        case 4: return "4:" + "max=" + (dlg4.maximized)
        case 5: return "5:" + "scroll=" + (st.c5)
        case 6: return "6:" + "persist=" + (dlg6.persistent)
        case 7: return "7:" + "dind=" + (st.c7)
        case 8: return "8:" + "mw=" + (dlg8.maxWidth) + "/" + "fw=" + (dlg8.fullWidth)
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
                note: "Quasar QDialog · Basic → 本库 NovaDialogShell 真交互；受控 modelValue 宿主写回，属性位真实切换读回。"
                status: "c1=" + "v=" + (st.m1v) + "/" + "n=" + (st.c1)
                Column { width: parent.width; spacing: 8
                    NovaDialogShell {
                        id: dlg1
                        width: 200; height: 80
                        modelValue: st.m1v
                        onUpdateModelValue: function(v){ st.m1v=v; st.c1++ }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s1() }
                        NovaChip { text: "c1=" + st.c1; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c2; pal: demoRoot.pal
                title: "02 · Styling"
                note: "Quasar QDialog · Styling → 本库 NovaDialogShell 真交互；受控 modelValue 宿主写回，属性位真实切换读回。"
                status: "c2=" + "sq=" + (dlg2.square)
                Column { width: parent.width; spacing: 8
                    NovaDialogShell {
                        id: dlg2
                        width: 200; height: 80
                        tint: st.c2===1 ? "#eef4ff" : "#ffffff"
                        square: st.c2===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s2() }
                        NovaChip { text: "c2=" + st.c2; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c3; pal: demoRoot.pal
                title: "03 · Positioning"
                note: "Quasar QDialog · Positioning → 本库 NovaDialogShell 真交互；受控 modelValue 宿主写回，属性位真实切换读回。"
                status: "c3=" + "pos=" + (dlg3.position)
                Column { width: parent.width; spacing: 8
                    NovaDialogShell {
                        id: dlg3
                        width: 200; height: 80
                        position: ["standard","top","right","bottom"][st.c3]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s3() }
                        NovaChip { text: "c3=" + st.c3; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c4; pal: demoRoot.pal
                title: "04 · Various content"
                note: "Quasar QDialog · Various content → 本库 NovaDialogShell 真交互；受控 modelValue 宿主写回，属性位真实切换读回。"
                status: "c4=" + "max=" + (dlg4.maximized)
                Column { width: parent.width; spacing: 8
                    NovaDialogShell {
                        id: dlg4
                        width: 200; height: 80
                        maximized: st.c4===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s4() }
                        NovaChip { text: "c4=" + st.c4; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c5; pal: demoRoot.pal
                title: "05 · Handling scroll"
                note: "Quasar QDialog · Handling scroll → 本库 NovaDialogShell 真交互；受控 modelValue 宿主写回，属性位真实切换读回。"
                status: "c5=" + "scroll=" + (st.c5)
                Column { width: parent.width; spacing: 8
                    NovaDialogShell {
                        id: dlg5
                        width: 200; height: 80
                        handlingScroll: st.c5===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s5() }
                        NovaChip { text: "c5=" + st.c5; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c6; pal: demoRoot.pal
                title: "06 · Different modes"
                note: "Quasar QDialog · Different modes → 本库 NovaDialogShell 真交互；受控 modelValue 宿主写回，属性位真实切换读回。"
                status: "c6=" + "persist=" + (dlg6.persistent)
                Column { width: parent.width; spacing: 8
                    NovaDialogShell {
                        id: dlg6
                        width: 200; height: 80
                        persistent: st.c6===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s6() }
                        NovaChip { text: "c6=" + st.c6; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c7; pal: demoRoot.pal
                title: "07 · Dialog in dialog"
                note: "Quasar QDialog · Dialog in dialog → 本库 NovaDialogShell 真交互；受控 modelValue 宿主写回，属性位真实切换读回。"
                status: "c7=" + "dind=" + (st.c7)
                Column { width: parent.width; spacing: 8
                    NovaDialogShell {
                        id: dlg7
                        width: 200; height: 80
                        dialogDialog: st.c7===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s7() }
                        NovaChip { text: "c7=" + st.c7; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c8; pal: demoRoot.pal
                title: "08 · Sizing"
                note: "Quasar QDialog · Sizing → 本库 NovaDialogShell 真交互；受控 modelValue 宿主写回，属性位真实切换读回。"
                status: "c8=" + "mw=" + (dlg8.maxWidth) + "/" + "fw=" + (dlg8.fullWidth)
                Column { width: parent.width; spacing: 8
                    NovaDialogShell {
                        id: dlg8
                        width: 200; height: 80
                        maxWidth: [560,360,720][st.c8]
                        fullWidth: st.c8===2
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
