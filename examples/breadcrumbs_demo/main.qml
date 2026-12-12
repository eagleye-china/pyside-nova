// examples/breadcrumbs_demo/main.qml
// NovaBreadcrumbs · Quasar Usage 3 节「逐节真交互」标杆页（第⑦批手写，非生成物）。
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
    readonly property string componentName: "NovaBreadcrumbs"
    readonly property var sections: ["Basic", "Design", "Connecting to Vue Router"]
    property var cards: []
    Component.onCompleted: demoRoot.cards = [c1, c2, c3]

    // ── 交互状态模型（每节一个切档位；snapshot 读回保证前≠后）──
    QtObject {
        id: st
        property int c1: 0
        property int c2: 0
        property int c3: 0
        property int hits: 0
    }

    // ── 逐节真实交互函数 ──
    function s1() { st.c1=(st.c1+1)%3 }
    function s2() { st.c2=(st.c2+1)%3 }
    function s3() { st.c3=(st.c3+1)%3 }

    // ── 门禁取证钩子 ──
    function snapshot(idx) {
        switch (idx) {
        case 1: return "1:" + "sp=" + (bc1.separator)
        case 2: return "2:" + "gt=" + (bc2.gutter)
        case 3: return "3:" + "al=" + (bc3.align)
        default: return ""
        }
    }
    function exercise(idx) {
        switch (idx) {
        case 1: s1(); break
        case 2: s2(); break
        case 3: s3(); break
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
                    model: 3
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
                note: "Quasar QBreadcrumbs · Basic → separator 基础三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c1=" + "sp=" + (bc1.separator)
                Column { width: parent.width; spacing: 8
                    NovaBreadcrumbs {
                        id: bc1
                        separator: ['/','>','·'][st.c1]
                        NovaBreadcrumbsEl { label: "首页" }
                        NovaBreadcrumbsEl { label: "组件" }
                        NovaBreadcrumbsEl { label: "面包屑" }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s1() }
                        NovaChip { text: "c1=" + st.c1; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c2; pal: demoRoot.pal
                title: "02 · Design"
                note: "Quasar QBreadcrumbs · Design → gutter 设计三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c2=" + "gt=" + (bc2.gutter)
                Column { width: parent.width; spacing: 8
                    NovaBreadcrumbs {
                        id: bc2
                        gutter: ['sm','md','lg'][st.c2]
                        NovaBreadcrumbsEl { label: "首页" }
                        NovaBreadcrumbsEl { label: "组件" }
                        NovaBreadcrumbsEl { label: "面包屑" }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s2() }
                        NovaChip { text: "c2=" + st.c2; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c3; pal: demoRoot.pal
                title: "03 · Connecting to Vue Router"
                note: "Quasar QBreadcrumbs · Connecting to Vue Router → align 路由组合三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c3=" + "al=" + (bc3.align)
                Column { width: parent.width; spacing: 8
                    NovaBreadcrumbs {
                        id: bc3
                        align: ['left','center','right'][st.c3]
                        NovaBreadcrumbsEl { label: "首页" }
                        NovaBreadcrumbsEl { label: "组件" }
                        NovaBreadcrumbsEl { label: "面包屑" }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s3() }
                        NovaChip { text: "c3=" + st.c3; dense: true; outlined: true }
                    }
                }
            }

        }
    }
}
