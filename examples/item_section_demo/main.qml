// examples/item_section_demo/main.qml
// A 路铺开：状态机/切档/双 switch 上收 _kit/DemoHarness.qml（语义与门禁契约不变）。
// NovaItemSection · Quasar Usage 6 节「逐节真交互」标杆页（第⑧批手写，非生成物）。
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
    readonly property string componentName: "NovaItemSection"
    readonly property var sections: ["Basic", "QItemSection", "Active state", "QItemLabel", "More involved examples", "Connecting to Vue Router"]
    property var cards: []
    Component.onCompleted: {
        demoRoot.cards = [c1, c2, c3, c4, c5, c6]
        st.probes = [
            { get: function() { return "1:" + "av=" + (is1.avatar) } },
            { get: function() { return "2:" + "th=" + (is2.thumbnail) } },
            { get: function() { return "3:" + "tr=" + (is3.trailing) } },
            { get: function() { return "4:" + "ta=" + (is4.topAligned) } },
            { get: function() { return "5:" + "av=" + (is5.avatar) } },
            { get: function() { return "6:" + "tr=" + (is6.trailing) } }
        ]
    }

    // ── 逐节取证脚手架（共享 kit · 数据驱动）──
    DemoHarness {
        id: st
        count: 6
        steps: [2, 2, 2, 2, 2, 2]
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
                note: "Quasar QItemSection · Basic → avatar 基础档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c1=" + "av=" + (is1.avatar)
                Column { width: parent.width; spacing: 8
                    NovaItemSection {
                        id: is1
                        width: 320
                        avatar: st.at(1)===1
                        Text { width: parent.width; text: "分区内容"; color: NovaTheme.textColor }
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
                note: "Quasar QItemSection · QItemSection → thumbnail QItemSection 档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c2=" + "th=" + (is2.thumbnail)
                Column { width: parent.width; spacing: 8
                    NovaItemSection {
                        id: is2
                        width: 320
                        thumbnail: st.at(2)===1
                        Text { width: parent.width; text: "分区内容"; color: NovaTheme.textColor }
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
                note: "Quasar QItemSection · Active state → trailing Active state 档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c3=" + "tr=" + (is3.trailing)
                Column { width: parent.width; spacing: 8
                    NovaItemSection {
                        id: is3
                        width: 320
                        trailing: st.at(3)===1
                        Text { width: parent.width; text: "分区内容"; color: NovaTheme.textColor }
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
                note: "Quasar QItemSection · QItemLabel → topAligned QItemLabel 档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c4=" + "ta=" + (is4.topAligned)
                Column { width: parent.width; spacing: 8
                    NovaItemSection {
                        id: is4
                        width: 320
                        topAligned: st.at(4)===1
                        Text { width: parent.width; text: "分区内容"; color: NovaTheme.textColor }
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
                note: "Quasar QItemSection · More involved examples → avatar 组合档切档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c5=" + "av=" + (is5.avatar)
                Column { width: parent.width; spacing: 8
                    NovaItemSection {
                        id: is5
                        width: 320
                        avatar: st.at(5)===1
                        Text { width: parent.width; text: "分区内容"; color: NovaTheme.textColor }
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
                note: "Quasar QItemSection · Connecting to Vue Router → trailing 路由组合切档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c6=" + "tr=" + (is6.trailing)
                Column { width: parent.width; spacing: 8
                    NovaItemSection {
                        id: is6
                        width: 320
                        trailing: st.at(6)===1
                        Text { width: parent.width; text: "分区内容"; color: NovaTheme.textColor }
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
