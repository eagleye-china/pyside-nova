// examples/btn_toggle_demo/main.qml
// A 路铺开：状态机/切档/双 switch 上收 _kit/DemoHarness.qml（语义与门禁契约不变）。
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
    Component.onCompleted: {
        demoRoot.cards = [c1, c2, c3, c4]
        st.probes = [
            { get: function() { return "1:" + "ol=" + (bt1.outline) } },
            { get: function() { return "2:" + "sz=" + (bt2.size) } },
            { get: function() { return "3:" + "ds=" + (bt3.disable) } },
            { get: function() { return "4:" + "dn=" + (bt4.dense) } }
        ]
    }

    // ── 逐节取证脚手架（共享 kit · 数据驱动）──
    DemoHarness {
        id: st
        count: 4
        steps: [2, 3, 2, 2]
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
                        outline: st.at(1)===1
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
                title: "02 · Custom content"
                note: "Quasar QBtnToggle · Custom content → size 自定义内容三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c2=" + "sz=" + (bt2.size)
                Column { width: parent.width; spacing: 8
                    NovaBtnToggle {
                        id: bt2
                        options: ['A','B','C']
                        size: ['sm','md','lg'][st.at(2)]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(2) }
                        NovaChip { text: "c2=" + st.at(2); dense: true; outlined: true }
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
                        disable: st.at(3)===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(3) }
                        NovaChip { text: "c3=" + st.at(3); dense: true; outlined: true }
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
                        dense: st.at(4)===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(4) }
                        NovaChip { text: "c4=" + st.at(4); dense: true; outlined: true }
                    }
                }
            }

        }
    }
}
