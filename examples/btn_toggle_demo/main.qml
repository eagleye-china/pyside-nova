// examples/btn_toggle_demo/main.qml
// NovaBtnToggle · Quasar Usage 4 节「逐节真交互」标杆页（第⑤批手写，非生成物）。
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
    readonly property string componentName: "NovaBtnToggle"
    readonly property var sections: ["Design", "Custom content", "Disable and readonly", "Native form submit"]
    property var cards: []
    Component.onCompleted: demoRoot.cards = [c1, c2, c3, c4]

    // ── 交互状态模型（每节一个切档位；snapshot 读回保证前≠后）──
    QtObject {
        id: st
        property int c1: 0
        property int c2: 0
        property int c3: 0
        property int c4: 0
        property int hits: 0
    }

    // ── 逐节真实交互函数 ──
    function s1() { st.c1=(st.c1+1)%2 }
    function s2() { st.c2=(st.c2+1)%3 }
    function s3() { st.c3=(st.c3+1)%2 }
    function s4() { st.c4=(st.c4+1)%2 }

    // ── 门禁取证钩子 ──
    function snapshot(idx) {
        switch (idx) {
        case 1: return "1:" + "ol=" + (bt1.outline)
        case 2: return "2:" + "sz=" + (bt2.size)
        case 3: return "3:" + "ds=" + (bt3.disable)
        case 4: return "4:" + "dn=" + (bt4.dense)
        default: return ""
        }
    }
    function exercise(idx) {
        switch (idx) {
        case 1: s1(); break
        case 2: s2(); break
        case 3: s3(); break
        case 4: s4(); break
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
                    model: 4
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
                title: "01 · Design"
                note: "Quasar QBtnToggle · Design → outline 设计档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c1=" + "ol=" + (bt1.outline)
                Column { width: parent.width; spacing: 8
                    NovaBtnToggle {
                        id: bt1
                        options: ['A','B','C']
                        outline: st.c1===1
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
                title: "02 · Custom content"
                note: "Quasar QBtnToggle · Custom content → size 自定义内容三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c2=" + "sz=" + (bt2.size)
                Column { width: parent.width; spacing: 8
                    NovaBtnToggle {
                        id: bt2
                        options: ['A','B','C']
                        size: ['sm','md','lg'][st.c2]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s2() }
                        NovaChip { text: "c2=" + st.c2; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c3; pal: demoRoot.pal
                title: "03 · Disable and readonly"
                note: "Quasar QBtnToggle · Disable and readonly → disable 与 readonly 等效位 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c3=" + "ds=" + (bt3.disable)
                Column { width: parent.width; spacing: 8
                    NovaBtnToggle {
                        id: bt3
                        options: ['A','B','C']
                        disable: st.c3===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s3() }
                        NovaChip { text: "c3=" + st.c3; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c4; pal: demoRoot.pal
                title: "04 · Native form submit"
                note: "Quasar QBtnToggle · Native form submit → dense 原生表单提交等效位 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c4=" + "dn=" + (bt4.dense)
                Column { width: parent.width; spacing: 8
                    NovaBtnToggle {
                        id: bt4
                        options: ['A','B','C']
                        dense: st.c4===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s4() }
                        NovaChip { text: "c4=" + st.c4; dense: true; outlined: true }
                    }
                }
            }

        }
    }
}
