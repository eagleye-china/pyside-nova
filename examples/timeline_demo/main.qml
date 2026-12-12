// examples/timeline_demo/main.qml
// NovaTimeline · Quasar Usage 6 节「逐节真交互」标杆页（第⑦批手写，非生成物）。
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
    readonly property string componentName: "NovaTimeline"
    readonly property var sections: ["Basic", "Using props only", "Using slots only", "Dark design", "Layouts and side selection", "Responsive"]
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
    function s2() { st.c2=(st.c2+1)%2 }
    function s3() { st.c3=(st.c3+1)%3 }
    function s4() { st.c4=(st.c4+1)%3 }
    function s5() { st.c5=(st.c5+1)%2 }
    function s6() { st.c6=(st.c6+1)%2 }

    // ── 门禁取证钩子 ──
    function snapshot(idx) {
        switch (idx) {
        case 1: return "1:" + "tc=" + (tl1.tint)
        case 2: return "2:" + "po=" + (tl2.propsOnly)
        case 3: return "3:" + "ly=" + (tl3.layout)
        case 4: return "4:" + "tc=" + (tl4.tint)
        case 5: return "5:" + "sd=" + (tl5.side)
        case 6: return "6:" + "rv=" + (tl6.responsiveVariant)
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
                note: "Quasar QTimeline · Basic → tint 基础三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c1=" + "tc=" + (tl1.tint)
                Column { width: parent.width; spacing: 8
                    NovaTimeline {
                        id: tl1
                        width: 420
                        tint: ['#1976d2','#e91e63','#4caf50'][st.c1]
                        NovaTimelineEntry { width: parent.width; title: "节点 A"; subtitle: "12-12"; body: "事件说明" }
                        NovaTimelineEntry { width: parent.width; title: "节点 B"; subtitle: "12-13"; body: "后续事件" }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s1() }
                        NovaChip { text: "c1=" + st.c1; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c2; pal: demoRoot.pal
                title: "02 · Using props only"
                note: "Quasar QTimeline · Using props only → propsOnly 能力位 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c2=" + "po=" + (tl2.propsOnly)
                Column { width: parent.width; spacing: 8
                    NovaTimeline {
                        id: tl2
                        width: 420
                        propsOnly: st.c2===1
                        NovaTimelineEntry { width: parent.width; title: "节点 A"; subtitle: "12-12"; body: "事件说明" }
                        NovaTimelineEntry { width: parent.width; title: "节点 B"; subtitle: "12-13"; body: "后续事件" }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s2() }
                        NovaChip { text: "c2=" + st.c2; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c3; pal: demoRoot.pal
                title: "03 · Using slots only"
                note: "Quasar QTimeline · Using slots only → layout 槽布局三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c3=" + "ly=" + (tl3.layout)
                Column { width: parent.width; spacing: 8
                    NovaTimeline {
                        id: tl3
                        width: 420
                        layout: ['dense','comfortable','loose'][st.c3]
                        NovaTimelineEntry { width: parent.width; title: "节点 A"; subtitle: "12-12"; body: "事件说明" }
                        NovaTimelineEntry { width: parent.width; title: "节点 B"; subtitle: "12-13"; body: "后续事件" }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s3() }
                        NovaChip { text: "c3=" + st.c3; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c4; pal: demoRoot.pal
                title: "04 · Dark design"
                note: "Quasar QTimeline · Dark design → tint 暗色设计三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c4=" + "tc=" + (tl4.tint)
                Column { width: parent.width; spacing: 8
                    NovaTimeline {
                        id: tl4
                        width: 420
                        tint: ['#1976d2','#37474f','#263238'][st.c4]
                        NovaTimelineEntry { width: parent.width; title: "节点 A"; subtitle: "12-12"; body: "事件说明" }
                        NovaTimelineEntry { width: parent.width; title: "节点 B"; subtitle: "12-13"; body: "后续事件" }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s4() }
                        NovaChip { text: "c4=" + st.c4; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c5; pal: demoRoot.pal
                title: "05 · Layouts and side selection"
                note: "Quasar QTimeline · Layouts and side selection → side 布局停靠档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c5=" + "sd=" + (tl5.side)
                Column { width: parent.width; spacing: 8
                    NovaTimeline {
                        id: tl5
                        width: 420
                        side: st.c5===0 ? 'left' : 'right'
                        NovaTimelineEntry { width: parent.width; title: "节点 A"; subtitle: "12-12"; body: "事件说明" }
                        NovaTimelineEntry { width: parent.width; title: "节点 B"; subtitle: "12-13"; body: "后续事件" }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s5() }
                        NovaChip { text: "c5=" + st.c5; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c6; pal: demoRoot.pal
                title: "06 · Responsive"
                note: "Quasar QTimeline · Responsive → responsiveVariant 响应式位 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c6=" + "rv=" + (tl6.responsiveVariant)
                Column { width: parent.width; spacing: 8
                    NovaTimeline {
                        id: tl6
                        width: 420
                        responsiveVariant: st.c6===1
                        NovaTimelineEntry { width: parent.width; title: "节点 A"; subtitle: "12-12"; body: "事件说明" }
                        NovaTimelineEntry { width: parent.width; title: "节点 B"; subtitle: "12-13"; body: "后续事件" }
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
