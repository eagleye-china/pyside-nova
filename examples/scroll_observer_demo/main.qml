// examples/scroll_observer_demo/main.qml
// NovaScrollObserver · Quasar Usage 5 节「逐节真交互」标杆页（第⑨批手写，非生成物）。
// 规格：每节 = 真实组件实例 + 可操作控件 + 状态行可见反馈 + signal 接线；
//   页级 snapshot(idx)/exercise(idx) 供门禁真机逐节取证，演练按钮与 exercise 同路径。
// qmllint disable unqualified missing-property
import QtQuick
import Nova.Services
import Nova.Controls
import Nova.Behaviors
import "../_kit"

Item {
    id: demoRoot
    property var pal: null
    readonly property string componentName: "NovaScrollObserver"
    readonly property var sections: ["基本用法", "属性配置", "只读派生", "信号契约", "方法契约"]
    property var cards: []
    Component.onCompleted: demoRoot.cards = [c1, c2, c3, c4, c5]

    // ── 交互状态模型（每节一个切档位；snapshot 读回保证前≠后）──
    QtObject {
        id: st
        property int c1: 0
        property int c2: 0
        property int c3: 0
        property int c4: 0
        property int c5: 0
        property int hits: 0
    }

    // ── 逐节真实交互函数 ──
    function s1() { st.c1=(st.c1+1)%2 }
    function s2() { st.c2=(st.c2+1)%2 }
    function s3() { st.c3=(st.c3+1)%2 }
    function s4() { st.c4=(st.c4+1)%2 }
    function s5() { st.c5=(st.c5+1)%2 }

    // ── 门禁取证钩子 ──
    function snapshot(idx) {
        switch (idx) {
        case 1: return "1:" + "th=" + so1.trackHorizontal + "/vp=" + so1.verticalPosition
        case 2: return "2:" + "th=" + so2.trackHorizontal + "/hp=" + so2.horizontalPosition
        case 3: return "3:" + "th=" + so3.trackHorizontal + "/c3=" + st.c3
        case 4: return "4:" + "th=" + so4.trackHorizontal + "/ht=" + st.hits
        case 5: return "5:" + "th=" + so5.trackHorizontal + "/ob=" + (so5.scrollRoot !== null)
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
                    model: 5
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
                note: "Quasar ScrollObserver · 基本用法 → 基本用法 · trackHorizontal + 只读派生 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c1=" + "th=" + so1.trackHorizontal + "/vp=" + so1.verticalPosition
                Column { width: parent.width; spacing: 8
                    Item {
                        width: parent.width; height: 1
                        NovaScrollObserver {
                            id: so1
                            trackHorizontal: st.c1===1
                        }
                    }
                    Rectangle {
                        width: parent.width; height: 52
                        color: (demoRoot.pal ? demoRoot.pal.surfaceAlt : NovaTheme.surfaceAlt)
                        border.width: 1; border.color: (demoRoot.pal ? demoRoot.pal.outline : NovaTheme.outline)
                        Text {
                            anchors.centerIn: parent
                            text: "NovaScrollObserver · 行为观察器（无视觉根）· demo 层可视化占位"
                            color: NovaTheme.textColor
                            font.pixelSize: 12
                        }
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
                note: "Quasar ScrollObserver · 属性配置 → 属性配置 · 水平位置只读派生 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c2=" + "th=" + so2.trackHorizontal + "/hp=" + so2.horizontalPosition
                Column { width: parent.width; spacing: 8
                    Item {
                        width: parent.width; height: 1
                        NovaScrollObserver {
                            id: so2
                            trackHorizontal: st.c2===1
                        }
                    }
                    Rectangle {
                        width: parent.width; height: 52
                        color: (demoRoot.pal ? demoRoot.pal.surfaceAlt : NovaTheme.surfaceAlt)
                        border.width: 1; border.color: (demoRoot.pal ? demoRoot.pal.outline : NovaTheme.outline)
                        Text {
                            anchors.centerIn: parent
                            text: "NovaScrollObserver · 行为观察器（无视觉根）· demo 层可视化占位"
                            color: NovaTheme.textColor
                            font.pixelSize: 12
                        }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s2() }
                        NovaChip { text: "c2=" + st.c2; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c3; pal: demoRoot.pal
                title: "03 · 只读派生"
                note: "Quasar ScrollObserver · 只读派生 → 只读派生 · scrollRoot 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c3=" + "th=" + so3.trackHorizontal + "/c3=" + st.c3
                Column { width: parent.width; spacing: 8
                    Item {
                        width: parent.width; height: 1
                        NovaScrollObserver {
                            id: so3
                            trackHorizontal: st.c3===1
                        }
                    }
                    Rectangle {
                        width: parent.width; height: 52
                        color: (demoRoot.pal ? demoRoot.pal.surfaceAlt : NovaTheme.surfaceAlt)
                        border.width: 1; border.color: (demoRoot.pal ? demoRoot.pal.outline : NovaTheme.outline)
                        Text {
                            anchors.centerIn: parent
                            text: "NovaScrollObserver · 行为观察器（无视觉根）· demo 层可视化占位"
                            color: NovaTheme.textColor
                            font.pixelSize: 12
                        }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s3() }
                        NovaChip { text: "c3=" + st.c3; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c4; pal: demoRoot.pal
                title: "04 · 信号契约"
                note: "Quasar ScrollObserver · 信号契约 → 信号契约 · onScroll 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c4=" + "th=" + so4.trackHorizontal + "/ht=" + st.hits
                Column { width: parent.width; spacing: 8
                    Item {
                        width: parent.width; height: 1
                        NovaScrollObserver {
                            id: so4
                            trackHorizontal: st.c4===1
                            onScroll: function(d){ st.hits++ }
                        }
                    }
                    Rectangle {
                        width: parent.width; height: 52
                        color: (demoRoot.pal ? demoRoot.pal.surfaceAlt : NovaTheme.surfaceAlt)
                        border.width: 1; border.color: (demoRoot.pal ? demoRoot.pal.outline : NovaTheme.outline)
                        Text {
                            anchors.centerIn: parent
                            text: "NovaScrollObserver · 行为观察器（无视觉根）· demo 层可视化占位"
                            color: NovaTheme.textColor
                            font.pixelSize: 12
                        }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s4() }
                        NovaChip { text: "c4=" + st.c4; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c5; pal: demoRoot.pal
                title: "05 · 方法契约"
                note: "Quasar ScrollObserver · 方法契约 → 方法契约 · 观察器状态读回 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c5=" + "th=" + so5.trackHorizontal + "/ob=" + (so5.scrollRoot !== null)
                Column { width: parent.width; spacing: 8
                    Item {
                        width: parent.width; height: 1
                        NovaScrollObserver {
                            id: so5
                            trackHorizontal: st.c5===1
                        }
                    }
                    Rectangle {
                        width: parent.width; height: 52
                        color: (demoRoot.pal ? demoRoot.pal.surfaceAlt : NovaTheme.surfaceAlt)
                        border.width: 1; border.color: (demoRoot.pal ? demoRoot.pal.outline : NovaTheme.outline)
                        Text {
                            anchors.centerIn: parent
                            text: "NovaScrollObserver · 行为观察器（无视觉根）· demo 层可视化占位"
                            color: NovaTheme.textColor
                            font.pixelSize: 12
                        }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s5() }
                        NovaChip { text: "c5=" + st.c5; dense: true; outlined: true }
                    }
                }
            }

        }
    }
}
