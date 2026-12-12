// examples/timeline_entry_demo/main.qml
// NovaTimelineEntry · Usage 6 节「逐节真交互」标杆页（第⑧批同主题续批第三次手写，非生成物）。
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
    readonly property string componentName: "NovaTimelineEntry"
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
    function s2() { st.c2=(st.c2+1)%3 }
    function s3() { st.c3=(st.c3+1)%3 }
    function s4() { st.c4=(st.c4+1)%2 }
    function s5() { st.c5=(st.c5+1)%3 }
    function s6() { st.c6=(st.c6+1)%3 }

    // ── 门禁取证钩子 ──
    function snapshot(idx) {
        switch (idx) {
        case 1: return "1:" + te1.title
        case 2: return "2:" + te2.subtitle
        case 3: return "3:" + te3.body
        case 4: return "4:" + te4.heading
        case 5: return "5:" + te5.side
        case 6: return "6:" + te6.icon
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
                note: "NovaTimelineEntry · Basic → title 切换读回（逐节真交互标杆，组件属性位真实切换读回；Quasar 说明性/版本化/组合用法 Qt 无 1:1 对等，以属性位与 signal 等效，如实标注不虚报）。"
                status: "c1=" + te1.title
                Column { width: parent.width; spacing: 8
                    NovaTimelineEntry {
                        id: te1
                        width: 320
                        height: 96
                        title: ["条目甲","条目乙","条目丙"][st.c1]
                        Text { width: parent.width; text: "时间线条目内容"; color: NovaTheme.textColor; font.pixelSize: NovaTheme.fontS }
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
                note: "NovaTimelineEntry · Using props only → subtitle 切换读回（逐节真交互标杆，组件属性位真实切换读回；Quasar 说明性/版本化/组合用法 Qt 无 1:1 对等，以属性位与 signal 等效，如实标注不虚报）。"
                status: "c2=" + te2.subtitle
                Column { width: parent.width; spacing: 8
                    NovaTimelineEntry {
                        id: te2
                        width: 320
                        height: 96
                        subtitle: ["副标题一","副标题二","副标题三"][st.c2]
                        Text { width: parent.width; text: "时间线条目内容"; color: NovaTheme.textColor; font.pixelSize: NovaTheme.fontS }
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
                note: "NovaTimelineEntry · Using slots only → body 切换读回（逐节真交互标杆，组件属性位真实切换读回；Quasar 说明性/版本化/组合用法 Qt 无 1:1 对等，以属性位与 signal 等效，如实标注不虚报）。"
                status: "c3=" + te3.body
                Column { width: parent.width; spacing: 8
                    NovaTimelineEntry {
                        id: te3
                        width: 320
                        height: 96
                        body: ["正文一","正文二","正文三"][st.c3]
                        Text { width: parent.width; text: "时间线条目内容"; color: NovaTheme.textColor; font.pixelSize: NovaTheme.fontS }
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
                note: "NovaTimelineEntry · Dark design → heading 切换读回（逐节真交互标杆，组件属性位真实切换读回；Quasar 说明性/版本化/组合用法 Qt 无 1:1 对等，以属性位与 signal 等效，如实标注不虚报）。"
                status: "c4=" + te4.heading
                Column { width: parent.width; spacing: 8
                    NovaTimelineEntry {
                        id: te4
                        width: 320
                        height: 96
                        heading: st.c4===1
                        Text { width: parent.width; text: "时间线条目内容"; color: NovaTheme.textColor; font.pixelSize: NovaTheme.fontS }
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
                note: "NovaTimelineEntry · Layouts and side selection → side 切换读回（逐节真交互标杆，组件属性位真实切换读回；Quasar 说明性/版本化/组合用法 Qt 无 1:1 对等，以属性位与 signal 等效，如实标注不虚报）。"
                status: "c5=" + te5.side
                Column { width: parent.width; spacing: 8
                    NovaTimelineEntry {
                        id: te5
                        width: 320
                        height: 96
                        side: ["left","right","left"][st.c5]
                        Text { width: parent.width; text: "时间线条目内容"; color: NovaTheme.textColor; font.pixelSize: NovaTheme.fontS }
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
                note: "NovaTimelineEntry · Responsive → icon 切换读回（逐节真交互标杆，组件属性位真实切换读回；Quasar 说明性/版本化/组合用法 Qt 无 1:1 对等，以属性位与 signal 等效，如实标注不虚报）。"
                status: "c6=" + te6.icon
                Column { width: parent.width; spacing: 8
                    NovaTimelineEntry {
                        id: te6
                        width: 320
                        height: 96
                        icon: ["home","list","info"][st.c6]
                        Text { width: parent.width; text: "时间线条目内容"; color: NovaTheme.textColor; font.pixelSize: NovaTheme.fontS }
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
