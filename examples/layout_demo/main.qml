// examples/layout_demo/main.qml
// NovaLayout · Quasar Usage 2 节「逐节真交互」标杆页（容器布局续批手写，非生成物）。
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
    readonly property string componentName: "NovaLayout"
    readonly property var sections: ["Understanding the “view” prop", "Containerized QLayout"]
    property var cards: []
    Component.onCompleted: demoRoot.cards = [c1, c2]

    // ── 交互状态模型（每节一个切档位；snapshot 读回保证前≠后）──
    QtObject {
        id: st
        property int c1: 0
        property int c2: 0
    }

    // ── 逐节真实交互函数 ──
    function s1() { st.c1=(st.c1+1)%2 }
    function s2() { st.c2=(st.c2+1)%2; ly2.toggleDrawer() }

    // ── 门禁取证钩子 ──
    function snapshot(idx) {
        switch (idx) {
        case 1: return "1:" + "vu=" + (ly1.understandingViewProp)
        case 2: return "2:" + "cq=" + (ly2.containerizedQlayout) + "/" + "do=" + (ly2.drawerOpen)
        default: return ""
        }
    }
    function exercise(idx) {
        switch (idx) {
        case 1: s1(); break
        case 2: s2(); break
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
                    model: 2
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
                title: "01 · Understanding the “view” prop"
                note: "Quasar QLayout · Understanding the view prop → DOC_NOTE 位与 pageColor 切换读回（说明性用法如实标注）。"
                status: "c1=" + "vu=" + (ly1.understandingViewProp)
                Column { width: parent.width; spacing: 8
                    NovaLayout {
                        id: ly1
                        width: parent.width; height: 80
                        understandingViewProp: st.c1===1
                                                pageColor: st.c1===1 ? '#eef4ff' : '#ffffff'
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s1() }
                        NovaChip { text: "c1=" + st.c1; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c2; pal: demoRoot.pal
                title: "02 · Containerized QLayout"
                note: "Quasar QLayout · Containerized QLayout → toggleDrawer 真调用 + drawerOpen 只读派生读回（无 drawerItem 时恒 false，如实标注）。"
                status: "c2=" + "cq=" + (ly2.containerizedQlayout) + "/" + "do=" + (ly2.drawerOpen)
                Column { width: parent.width; spacing: 8
                    NovaLayout {
                        id: ly2
                        width: parent.width; height: 80
                        containerizedQlayout: st.c2===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s2() }
                        NovaChip { text: "c2=" + st.c2; dense: true; outlined: true }
                    }
                }
            }

        }
    }
}
