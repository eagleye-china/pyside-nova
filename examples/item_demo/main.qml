// examples/item_demo/main.qml
// A 路铺开：状态机/切档/双 switch 上收 _kit/DemoHarness.qml（语义与门禁契约不变）。
// NovaItem · Quasar Usage 6 节「逐节真交互」标杆页（第⑧批手写，非生成物）。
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
    readonly property string componentName: "NovaItem"
    readonly property var sections: ["Basic", "QItemSection", "Active state", "QItemLabel", "More involved examples", "Connecting to Vue Router"]
    property var cards: []
    Component.onCompleted: {
        demoRoot.cards = [c1, c2, c3, c4, c5, c6]
        st.probes = [
            { get: function() { return "1:" + "lb=" + (it1.label) } },
            { get: function() { return "2:" + "ic=" + (it2.icon) } },
            { get: function() { return "3:" + "ac=" + (it3.active) } },
            { get: function() { return "4:" + "cp=" + (it4.caption) } },
            { get: function() { return "5:" + "ex=" + (it5.expandable) } },
            { get: function() { return "6:" + "ck=" + (it6.clickable) } }
        ]
    }

    // ── 逐节取证脚手架（共享 kit · 数据驱动）──
    DemoHarness {
        id: st
        count: 6
        steps: [3, 3, 2, 3, 2, 2]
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
                note: "Quasar QItem · Basic → label 基础三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c1=" + "lb=" + (it1.label)
                Column { width: parent.width; spacing: 8
                    NovaItem {
                        id: it1
                        caption: "副标题"
                        width: 360
                        label: ['列表项','主文案','标题'][st.at(1)]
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
                note: "Quasar QItem · QItemSection → icon QItemSection 三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c2=" + "ic=" + (it2.icon)
                Column { width: parent.width; spacing: 8
                    NovaItem {
                        id: it2
                        label: "列表项"
                        caption: "副标题"
                        width: 360
                        icon: ['','mdi:home','mdi:star'][st.at(2)]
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
                note: "Quasar QItem · Active state → active 激活态 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c3=" + "ac=" + (it3.active)
                Column { width: parent.width; spacing: 8
                    NovaItem {
                        id: it3
                        label: "列表项"
                        caption: "副标题"
                        width: 360
                        active: st.at(3)===1
                        onClicked: st.hit()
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
                note: "Quasar QItem · QItemLabel → caption QItemLabel 三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c4=" + "cp=" + (it4.caption)
                Column { width: parent.width; spacing: 8
                    NovaItem {
                        id: it4
                        label: "列表项"
                        width: 360
                        caption: ['副标题','说明','辅助'][st.at(4)]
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
                note: "Quasar QItem · More involved examples → expandable 组合档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c5=" + "ex=" + (it5.expandable)
                Column { width: parent.width; spacing: 8
                    NovaItem {
                        id: it5
                        label: "列表项"
                        caption: "副标题"
                        width: 360
                        expandable: st.at(5)===1
                        onExpandRequested: function(e){ st.hit() }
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
                note: "Quasar QItem · Connecting to Vue Router → clickable 路由组合等效 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c6=" + "ck=" + (it6.clickable)
                Column { width: parent.width; spacing: 8
                    NovaItem {
                        id: it6
                        label: "列表项"
                        caption: "副标题"
                        width: 360
                        clickable: st.at(6)===1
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
