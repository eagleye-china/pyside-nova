// examples/chat_message_demo/main.qml
// A 路铺开：状态机/切档/双 switch 上收 _kit/DemoHarness.qml（语义与门禁契约不变）。
// NovaChatMessage · Quasar Usage 4 节「逐节真交互」标杆页（第⑧批手写，非生成物）。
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
    readonly property string componentName: "NovaChatMessage"
    readonly property var sections: ["The basics", "Customization", "Slots", "Sanitization"]
    property var cards: []
    Component.onCompleted: {
        demoRoot.cards = [c1, c2, c3, c4]
        st.probes = [
            { get: function() { return "1:" + "tx=" + (cm1.text) } },
            { get: function() { return "2:" + "tc=" + (cm2.tint) } },
            { get: function() { return "3:" + "sz=" + (cm3.size) } },
            { get: function() { return "4:" + "sa=" + (cm4.sanitization) } }
        ]
    }

    // ── 逐节取证脚手架（共享 kit · 数据驱动）──
    DemoHarness {
        id: st
        count: 4
        steps: [3, 3, 3, 2]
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
                title: "01 · The basics"
                note: "Quasar QChatMessage · The basics → text 基础三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c1=" + "tx=" + (cm1.text)
                Column { width: parent.width; spacing: 8
                    NovaChatMessage {
                        id: cm1
                        name: "小诺"
                        stamp: "06:40"
                        width: 420
                        text: [['你好'],['你好','收到'],['继续']][st.at(1)]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(1) }
                        NovaChip { text: "c1=" + st.at(1); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c2; pal: demoRoot.pal
                title: "02 · Customization"
                note: "Quasar QChatMessage · Customization → tint 定制三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c2=" + "tc=" + (cm2.tint)
                Column { width: parent.width; spacing: 8
                    NovaChatMessage {
                        id: cm2
                        name: "小诺"
                        text: ["你好","收到"]
                        stamp: "06:40"
                        width: 420
                        tint: ['#e3f2fd','#fce4ec','#e8f5e9'][st.at(2)]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(2) }
                        NovaChip { text: "c2=" + st.at(2); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c3; pal: demoRoot.pal
                title: "03 · Slots"
                note: "Quasar QChatMessage · Slots → size 槽档三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c3=" + "sz=" + (cm3.size)
                Column { width: parent.width; spacing: 8
                    NovaChatMessage {
                        id: cm3
                        name: "小诺"
                        text: ["你好","收到"]
                        stamp: "06:40"
                        width: 420
                        size: [8,10,12][st.at(3)]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(3) }
                        NovaChip { text: "c3=" + st.at(3); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c4; pal: demoRoot.pal
                title: "04 · Sanitization"
                note: "Quasar QChatMessage · Sanitization → sanitization 净化档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c4=" + "sa=" + (cm4.sanitization)
                Column { width: parent.width; spacing: 8
                    NovaChatMessage {
                        id: cm4
                        name: "小诺"
                        text: ["你好","收到"]
                        stamp: "06:40"
                        width: 420
                        sanitization: st.at(4)===1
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
