// examples/panel_demo/main.qml
// NovaPanel · Usage 6 节「逐节真交互」标杆页（第⑩批续批手写，非生成物）。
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
    readonly property string componentName: "NovaPanel"
    readonly property var sections: ["基本用法", "属性配置", "状态镜像", "只读派生", "信号契约", "方法契约"]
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
    function s1() { st.c1=(st.c1+1)%2 }
    function s2() { st.c2=(st.c2+1)%3 }
    function s3() { st.c3=(st.c3+1)%2 }
    function s4() { st.c4=(st.c4+1)%2 }
    function s5() { st.c5=(st.c5+1)%2; pn5.toggleCollapse() }
    function s6() { st.c6=(st.c6+1)%2; pn6.toggleCollapse() }

    // ── 门禁取证钩子 ──
    function snapshot(idx) {
        switch (idx) {
        case 1: return "1:" + pn1.title
        case 2: return "2:" + pn2.padding
        case 3: return "3:" + pn3._expanded
        case 4: return "4:" + pn4._hasHeader
        case 5: return "5:" + "h=" + st.hits
        case 6: return "6:" + pn6.collapsed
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
                title: "01 · 基本用法"
                note: "NovaPanel · 基本用法 → title 中文标题切换读回（逐节真交互标杆，组件属性位真实切换读回；Quasar 说明性/版本化/组合用法 Qt 无 1:1 对等，以属性位与 signal 等效，如实标注不虚报）。"
                status: "c1=" + pn1.title
                Column { width: parent.width; spacing: 8
                    NovaPanel {
                        id: pn1
                        width: 340
                        height: 140
                        title: ["面板标题","面板标题·已演练"][st.c1]
                        Text { width: parent.width; text: "面板正文内容"; color: NovaTheme.textColor; font.pixelSize: NovaTheme.fontS }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s1() }
                        NovaChip { text: "c1=" + st.c1; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c2; pal: demoRoot.pal
                title: "02 · 属性配置"
                note: "NovaPanel · 属性配置 → padding 三档切换读回（逐节真交互标杆，组件属性位真实切换读回；Quasar 说明性/版本化/组合用法 Qt 无 1:1 对等，以属性位与 signal 等效，如实标注不虚报）。"
                status: "c2=" + pn2.padding
                Column { width: parent.width; spacing: 8
                    NovaPanel {
                        id: pn2
                        width: 340
                        height: 140
                        padding: [12,20,28][st.c2]
                        Text { width: parent.width; text: "面板正文内容"; color: NovaTheme.textColor; font.pixelSize: NovaTheme.fontS }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s2() }
                        NovaChip { text: "c2=" + st.c2; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c3; pal: demoRoot.pal
                title: "03 · 状态镜像"
                note: "NovaPanel · 状态镜像 → _expanded 状态镜像随 collapsed 切换读回（逐节真交互标杆，组件属性位真实切换读回；Quasar 说明性/版本化/组合用法 Qt 无 1:1 对等，以属性位与 signal 等效，如实标注不虚报）。"
                status: "c3=" + pn3._expanded
                Column { width: parent.width; spacing: 8
                    NovaPanel {
                        id: pn3
                        width: 340
                        height: 140
                        collapsible: true
                        collapsed: st.c3===1
                        Text { width: parent.width; text: "面板正文内容"; color: NovaTheme.textColor; font.pixelSize: NovaTheme.fontS }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s3() }
                        NovaChip { text: "c3=" + st.c3; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c4; pal: demoRoot.pal
                title: "04 · 只读派生"
                note: "NovaPanel · 只读派生 → _hasHeader 只读派生随 title 切换读回（逐节真交互标杆，组件属性位真实切换读回；Quasar 说明性/版本化/组合用法 Qt 无 1:1 对等，以属性位与 signal 等效，如实标注不虚报）。"
                status: "c4=" + pn4._hasHeader
                Column { width: parent.width; spacing: 8
                    NovaPanel {
                        id: pn4
                        width: 340
                        height: 140
                        title: st.c4===0 ? "" : "有头部"
                        Text { width: parent.width; text: "面板正文内容"; color: NovaTheme.textColor; font.pixelSize: NovaTheme.fontS }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s4() }
                        NovaChip { text: "c4=" + st.c4; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c5; pal: demoRoot.pal
                title: "05 · 信号契约"
                note: "NovaPanel · 信号契约 → onCollapseRequested 计数读回（逐节真交互标杆，组件属性位真实切换读回；Quasar 说明性/版本化/组合用法 Qt 无 1:1 对等，以属性位与 signal 等效，如实标注不虚报）。"
                status: "c5=" + "h=" + st.hits
                Column { width: parent.width; spacing: 8
                    NovaPanel {
                        id: pn5
                        width: 340
                        height: 140
                        collapsible: true
                        onCollapseRequested: function(collapsed) { st.hits++ }
                        Text { width: parent.width; text: "面板正文内容"; color: NovaTheme.textColor; font.pixelSize: NovaTheme.fontS }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s5() }
                        NovaChip { text: "c5=" + st.c5; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c6; pal: demoRoot.pal
                title: "06 · 方法契约"
                note: "NovaPanel · 方法契约 → toggleCollapse() 自写 collapsed 后读回（逐节真交互标杆，组件属性位真实切换读回；Quasar 说明性/版本化/组合用法 Qt 无 1:1 对等，以属性位与 signal 等效，如实标注不虚报）。"
                status: "c6=" + pn6.collapsed
                Column { width: parent.width; spacing: 8
                    NovaPanel {
                        id: pn6
                        width: 340
                        height: 140
                        collapsible: true
                        Text { width: parent.width; text: "面板正文内容"; color: NovaTheme.textColor; font.pixelSize: NovaTheme.fontS }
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
