// examples/item_demo/main.qml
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
    Component.onCompleted: demoRoot.cards = [c1, c2, c3, c4, c5, c6]

    // ── 交互状态模型（每节一个切档位；snapshot 读回保证前≠后）──
    QtObject {
        id: st
        property int c1: 0
        property int c2: 0
        property int c3: 0
        property int c4: 0
        property int c5: 0
        property int c6: 0
        property int hits: 0
    }

    // ── 逐节真实交互函数 ──
    function s1() { st.c1=(st.c1+1)%3 }
    function s2() { st.c2=(st.c2+1)%3 }
    function s3() { st.c3=(st.c3+1)%2 }
    function s4() { st.c4=(st.c4+1)%3 }
    function s5() { st.c5=(st.c5+1)%2 }
    function s6() { st.c6=(st.c6+1)%2 }

    // ── 门禁取证钩子 ──
    function snapshot(idx) {
        switch (idx) {
        case 1: return "1:" + "lb=" + (it1.label)
        case 2: return "2:" + "ic=" + (it2.icon)
        case 3: return "3:" + "ac=" + (it3.active)
        case 4: return "4:" + "cp=" + (it4.caption)
        case 5: return "5:" + "ex=" + (it5.expandable)
        case 6: return "6:" + "ck=" + (it6.clickable)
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
                        label: ['列表项','主文案','标题'][st.c1]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s1() }
                        NovaChip { text: "c1=" + st.c1; dense: true; outlined: true }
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
                        icon: ['','mdi:home','mdi:star'][st.c2]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s2() }
                        NovaChip { text: "c2=" + st.c2; dense: true; outlined: true }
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
                        active: st.c3===1
                        onClicked: st.hits++
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s3() }
                        NovaChip { text: "c3=" + st.c3; dense: true; outlined: true }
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
                        caption: ['副标题','说明','辅助'][st.c4]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s4() }
                        NovaChip { text: "c4=" + st.c4; dense: true; outlined: true }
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
                        expandable: st.c5===1
                        onExpandRequested: function(e){ st.hits++ }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s5() }
                        NovaChip { text: "c5=" + st.c5; dense: true; outlined: true }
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
                        clickable: st.c6===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s6() }
                        NovaChip { text: "c6=" + st.c6; dense: true; outlined: true }
                    }
                }
            }

        }
    }
}
