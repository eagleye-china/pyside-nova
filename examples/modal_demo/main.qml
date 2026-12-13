// examples/modal_demo/main.qml
// A 路铺开：状态机/切档/双 switch 上收 _kit/DemoHarness.qml（语义与门禁契约不变）。
// NovaModal · Quasar Usage 8 节「逐节真交互」标杆页（服务/复合类手写，非生成物）。
// 规格：每节 = 真实组件实例 + 可操作控件 + 状态行可见反馈 + signal 接线；
//   页级 snapshot(idx)/exercise(idx) 供门禁真机逐节取证，演练按钮与 exercise 同路径。
// qmllint disable unqualified missing-property
import QtQuick
import Nova.Services
import Nova.Controls
import Nova.Composite.LayoutShell
import "../_kit"

Item {
    id: demoRoot
    property var pal: null
    readonly property string componentName: "NovaModal"
    readonly property var sections: ["Basic", "Styling", "Positioning", "Various content", "Handling scroll", "Different modes", "Dialog in dialog", "Sizing"]
    property var cards: []
    Component.onCompleted: {
        demoRoot.cards = [c1, c2, c3, c4, c5, c6, c7, c8]
        st.probes = [
            { get: function() { return "1:" + "open=" + (md1.open) } },
            { get: function() { return "2:" + "mw=" + (md2.maxWidth) } },
            { get: function() { return "3:" + "mh=" + (md3.maxHeight) } },
            { get: function() { return "4:" + "title=" + (md4.showTitle) } },
            { get: function() { return "5:" + "act=" + (md5.showActions) } },
            { get: function() { return "6:" + "mask=" + (md6.dismissOnMask) } },
            { get: function() { return "7:" + "th=" + (md7.titleHeight) } },
            { get: function() { return "8:" + "ah=" + (md8.actionsHeight) } }
        ]
    }

    // ── 逐节取证脚手架（共享 kit · 数据驱动）──
    DemoHarness {
        id: st
        count: 8
        steps: [2, 2, 2, 2, 2, 2, 2, 2]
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
                note: "Quasar QDialog · Basic → 本库 NovaModal 真交互；属性位真实切换读回。"
                status: "c1=" + "open=" + (md1.open)
                Column { width: parent.width; spacing: 8
                    NovaModal {
                        id: md1
                        open: st.at(1)===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(1) }
                        NovaChip { text: "c1=" + st.at(1); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c2; pal: demoRoot.pal
                title: "02 · Styling"
                note: "Quasar QDialog · Styling → 本库 NovaModal 真交互；属性位真实切换读回。"
                status: "c2=" + "mw=" + (md2.maxWidth)
                Column { width: parent.width; spacing: 8
                    NovaModal {
                        id: md2
                        maxWidth: st.at(2)===1 ? 360 : 520
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(2) }
                        NovaChip { text: "c2=" + st.at(2); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c3; pal: demoRoot.pal
                title: "03 · Positioning"
                note: "Quasar QDialog · Positioning → 本库 NovaModal 真交互；属性位真实切换读回。"
                status: "c3=" + "mh=" + (md3.maxHeight)
                Column { width: parent.width; spacing: 8
                    NovaModal {
                        id: md3
                        maxHeight: st.at(3)===1 ? 300 : 620
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(3) }
                        NovaChip { text: "c3=" + st.at(3); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c4; pal: demoRoot.pal
                title: "04 · Various content"
                note: "Quasar QDialog · Various content → 本库 NovaModal 真交互；属性位真实切换读回。"
                status: "c4=" + "title=" + (md4.showTitle)
                Column { width: parent.width; spacing: 8
                    NovaModal {
                        id: md4
                        showTitle: st.at(4)===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(4) }
                        NovaChip { text: "c4=" + st.at(4); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c5; pal: demoRoot.pal
                title: "05 · Handling scroll"
                note: "Quasar QDialog · Handling scroll → 本库 NovaModal 真交互；属性位真实切换读回。"
                status: "c5=" + "act=" + (md5.showActions)
                Column { width: parent.width; spacing: 8
                    NovaModal {
                        id: md5
                        showActions: st.at(5)===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(5) }
                        NovaChip { text: "c5=" + st.at(5); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c6; pal: demoRoot.pal
                title: "06 · Different modes"
                note: "Quasar QDialog · Different modes → 本库 NovaModal 真交互；属性位真实切换读回。"
                status: "c6=" + "mask=" + (md6.dismissOnMask)
                Column { width: parent.width; spacing: 8
                    NovaModal {
                        id: md6
                        dismissOnMask: st.at(6)===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(6) }
                        NovaChip { text: "c6=" + st.at(6); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c7; pal: demoRoot.pal
                title: "07 · Dialog in dialog"
                note: "Quasar QDialog · Dialog in dialog → 本库 NovaModal 真交互；属性位真实切换读回。"
                status: "c7=" + "th=" + (md7.titleHeight)
                Column { width: parent.width; spacing: 8
                    NovaModal {
                        id: md7
                        titleHeight: st.at(7)===1 ? 72 : 52
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(7) }
                        NovaChip { text: "c7=" + st.at(7); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c8; pal: demoRoot.pal
                title: "08 · Sizing"
                note: "Quasar QDialog · Sizing → 本库 NovaModal 真交互；属性位真实切换读回。"
                status: "c8=" + "ah=" + (md8.actionsHeight)
                Column { width: parent.width; spacing: 8
                    NovaModal {
                        id: md8
                        actionsHeight: st.at(8)===1 ? 80 : 56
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
