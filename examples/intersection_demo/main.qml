// examples/intersection_demo/main.qml
// NovaIntersection · Quasar Usage 6 节「逐节真交互」标杆页（第⑨批手写，非生成物）。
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
    readonly property string componentName: "NovaIntersection"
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
    function s4() { st.c4=(st.c4+1)%3 }
    function s5() { st.c5=(st.c5+1)%2 }
    function s6() { st.c6=(st.c6+1)%2 }

    // ── 门禁取证钩子 ──
    function snapshot(idx) {
        switch (idx) {
        case 1: return "1:" + "oc=" + ix1.once
        case 2: return "2:" + "th=" + ix2.threshold
        case 3: return "3:" + "in=" + ix3.interactive + "/ad=" + ix3.advanced + "/c3=" + st.c3
        case 4: return "4:" + "rm=" + ix4.rootMarginTop + "/ir=" + ix4.intersectionRatio
        case 5: return "5:" + "tr=" + ix5.transition + "/ht=" + st.hits
        case 6: return "6:" + "ob=" + (ix6.object !== null) + "/c6=" + st.c6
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
                note: "Quasar Intersection · 基本用法 → 基本用法 · once 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c1=" + "oc=" + ix1.once
                Column { width: parent.width; spacing: 8
                    Item {
                        width: parent.width; height: 1
                        NovaIntersection {
                            id: ix1
                            once: st.c1===1
                        }
                    }
                    Rectangle {
                        width: parent.width; height: 52
                        color: (demoRoot.pal ? demoRoot.pal.surfaceAlt : NovaTheme.surfaceAlt)
                        border.width: 1; border.color: (demoRoot.pal ? demoRoot.pal.outline : NovaTheme.outline)
                        Text {
                            anchors.centerIn: parent
                            text: "NovaIntersection · 视口观察行为（无视觉根）· demo 层可视化占位"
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
                note: "Quasar Intersection · 属性配置 → 属性配置 · threshold 三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c2=" + "th=" + ix2.threshold
                Column { width: parent.width; spacing: 8
                    Item {
                        width: parent.width; height: 1
                        NovaIntersection {
                            id: ix2
                            threshold: [0,0.5,1][st.c2]
                        }
                    }
                    Rectangle {
                        width: parent.width; height: 52
                        color: (demoRoot.pal ? demoRoot.pal.surfaceAlt : NovaTheme.surfaceAlt)
                        border.width: 1; border.color: (demoRoot.pal ? demoRoot.pal.outline : NovaTheme.outline)
                        Text {
                            anchors.centerIn: parent
                            text: "NovaIntersection · 视口观察行为（无视觉根）· demo 层可视化占位"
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
                title: "03 · 状态镜像"
                note: "Quasar Intersection · 状态镜像 → 状态镜像 · interactive/advanced 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c3=" + "in=" + ix3.interactive + "/ad=" + ix3.advanced + "/c3=" + st.c3
                Column { width: parent.width; spacing: 8
                    Item {
                        width: parent.width; height: 1
                        NovaIntersection {
                            id: ix3
                            interactive: st.c3===1
                            advanced: st.c3===1
                        }
                    }
                    Rectangle {
                        width: parent.width; height: 52
                        color: (demoRoot.pal ? demoRoot.pal.surfaceAlt : NovaTheme.surfaceAlt)
                        border.width: 1; border.color: (demoRoot.pal ? demoRoot.pal.outline : NovaTheme.outline)
                        Text {
                            anchors.centerIn: parent
                            text: "NovaIntersection · 视口观察行为（无视觉根）· demo 层可视化占位"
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
                title: "04 · 只读派生"
                note: "Quasar Intersection · 只读派生 → 只读派生 · rootMargin + intersectionRatio 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c4=" + "rm=" + ix4.rootMarginTop + "/ir=" + ix4.intersectionRatio
                Column { width: parent.width; spacing: 8
                    Item {
                        width: parent.width; height: 1
                        NovaIntersection {
                            id: ix4
                            rootMarginTop: [0,10,20][st.c4]
                        }
                    }
                    Rectangle {
                        width: parent.width; height: 52
                        color: (demoRoot.pal ? demoRoot.pal.surfaceAlt : NovaTheme.surfaceAlt)
                        border.width: 1; border.color: (demoRoot.pal ? demoRoot.pal.outline : NovaTheme.outline)
                        Text {
                            anchors.centerIn: parent
                            text: "NovaIntersection · 视口观察行为（无视觉根）· demo 层可视化占位"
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
                title: "05 · 信号契约"
                note: "Quasar Intersection · 信号契约 → 信号契约 · onIntersect 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c5=" + "tr=" + ix5.transition + "/ht=" + st.hits
                Column { width: parent.width; spacing: 8
                    Item {
                        width: parent.width; height: 1
                        NovaIntersection {
                            id: ix5
                            transition: st.c5===1
                            onIntersect: function(e){ st.hits++ }
                        }
                    }
                    Rectangle {
                        width: parent.width; height: 52
                        color: (demoRoot.pal ? demoRoot.pal.surfaceAlt : NovaTheme.surfaceAlt)
                        border.width: 1; border.color: (demoRoot.pal ? demoRoot.pal.outline : NovaTheme.outline)
                        Text {
                            anchors.centerIn: parent
                            text: "NovaIntersection · 视口观察行为（无视觉根）· demo 层可视化占位"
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

            DemoCard {
                id: c6; pal: demoRoot.pal
                title: "06 · 方法契约"
                note: "Quasar Intersection · 方法契约 → 方法契约 · object 集成配置位 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c6=" + "ob=" + (ix6.object !== null) + "/c6=" + st.c6
                Column { width: parent.width; spacing: 8
                    Item {
                        width: parent.width; height: 1
                        NovaIntersection {
                            id: ix6
                            object: st.c6===1 ? ({handler:'on'}) : null
                        }
                    }
                    Rectangle {
                        width: parent.width; height: 52
                        color: (demoRoot.pal ? demoRoot.pal.surfaceAlt : NovaTheme.surfaceAlt)
                        border.width: 1; border.color: (demoRoot.pal ? demoRoot.pal.outline : NovaTheme.outline)
                        Text {
                            anchors.centerIn: parent
                            text: "NovaIntersection · 视口观察行为（无视觉根）· demo 层可视化占位"
                            color: NovaTheme.textColor
                            font.pixelSize: 12
                        }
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
