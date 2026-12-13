// examples/item_label_demo/main.qml
// A 路铺开：状态机/切档/双 switch 上收 _kit/DemoHarness.qml（语义与门禁契约不变）。
// NovaItemLabel · Quasar Usage 6 节「逐节真交互」标杆页（第⑧批手写，非生成物）。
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
    readonly property string componentName: "NovaItemLabel"
    readonly property var sections: ["Basic", "QItemSection", "Active state", "QItemLabel", "More involved examples", "Connecting to Vue Router"]
    property var cards: []
    Component.onCompleted: {
        demoRoot.cards = [c1, c2, c3, c4, c5, c6]
        st.probes = [
            { get: function() { return "1:" + "tx=" + (il1.text) } },
            { get: function() { return "2:" + "ov=" + (il2.overline) } },
            { get: function() { return "3:" + "cp=" + (il3.caption) } },
            { get: function() { return "4:" + "hd=" + (il4.header) } },
            { get: function() { return "5:" + "ln=" + (il5.lines) } },
            { get: function() { return "6:" + "ov=" + (il6.overline) } }
        ]
    }

    // ── 逐节取证脚手架（共享 kit · 数据驱动）──
    DemoHarness {
        id: st
        count: 6
        steps: [3, 2, 2, 2, 3, 2]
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
                    model: 6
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
                note: "Quasar QItemLabel · Basic → text 基础三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c1=" + "tx=" + (il1.text)
                Column { width: parent.width; spacing: 8
                    NovaItemLabel {
                        id: il1
                        width: 360
                        text: ['标签文案','主标签','列表标签'][st.at(1)]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(1) }
                        NovaChip { text: "c1=" + st.at(1); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c2; pal: demoRoot.pal
                title: "02 · QItemSection"
                note: "Quasar QItemLabel · QItemSection → overline QItemSection 档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c2=" + "ov=" + (il2.overline)
                Column { width: parent.width; spacing: 8
                    NovaItemLabel {
                        id: il2
                        text: "标签文案"
                        width: 360
                        overline: st.at(2)===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(2) }
                        NovaChip { text: "c2=" + st.at(2); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c3; pal: demoRoot.pal
                title: "03 · Active state"
                note: "Quasar QItemLabel · Active state → caption Active state 档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c3=" + "cp=" + (il3.caption)
                Column { width: parent.width; spacing: 8
                    NovaItemLabel {
                        id: il3
                        text: "标签文案"
                        width: 360
                        caption: st.at(3)===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(3) }
                        NovaChip { text: "c3=" + st.at(3); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c4; pal: demoRoot.pal
                title: "04 · QItemLabel"
                note: "Quasar QItemLabel · QItemLabel → header QItemLabel 档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c4=" + "hd=" + (il4.header)
                Column { width: parent.width; spacing: 8
                    NovaItemLabel {
                        id: il4
                        text: "标签文案"
                        width: 360
                        header: st.at(4)===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(4) }
                        NovaChip { text: "c4=" + st.at(4); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c5; pal: demoRoot.pal
                title: "05 · More involved examples"
                note: "Quasar QItemLabel · More involved examples → lines 组合档三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c5=" + "ln=" + (il5.lines)
                Column { width: parent.width; spacing: 8
                    NovaItemLabel {
                        id: il5
                        text: "标签文案"
                        width: 360
                        lines: [0,1,3][st.at(5)]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(5) }
                        NovaChip { text: "c5=" + st.at(5); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c6; pal: demoRoot.pal
                title: "06 · Connecting to Vue Router"
                note: "Quasar QItemLabel · Connecting to Vue Router → overline 路由组合切档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c6=" + "ov=" + (il6.overline)
                Column { width: parent.width; spacing: 8
                    NovaItemLabel {
                        id: il6
                        text: "标签文案"
                        width: 360
                        overline: st.at(6)===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(6) }
                        NovaChip { text: "c6=" + st.at(6); dense: true; outlined: true }
                    }
                }
            }

        }
    }
}
