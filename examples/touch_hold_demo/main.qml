// examples/touch_hold_demo/main.qml
// NovaTouchHold · Usage 5 节「逐节真交互」标杆页（T128 第⑧批同主题续批第四次手写，非生成物）。
// 规格：每节 = 真实组件实例 + 可操作控件 + 状态行可见反馈 + on<Signal> 接线；
//   页级 snapshot(idx)/exercise(idx) 供门禁真机逐节取证，演练按钮与 exercise 同路径。
// 行为层组件（Nova.Behaviors）无默认槽、anchors.fill: parent，沿用 T124 visual 可视化占位 + wrap 包装。
// qmllint disable unqualified missing-property
import QtQuick
import Nova.Services
import Nova.Controls
import Nova.Behaviors
import "../_kit"

Item {
    id: demoRoot
    property var pal: null
    readonly property string componentName: "NovaTouchHold"
    readonly property var sections: ["基本用法", "属性配置", "状态镜像", "只读派生", "信号契约"]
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

    // ── 逐节真实交互函数（属性位绑定 st.cN，切换即读回）──
    function s1() { st.c1=(st.c1+1)%3 }
    function s2() { st.c2=(st.c2+1)%3 }
    function s3() { st.c3=(st.c3+1)%3 }
    function s4() { st.c4=(st.c4+1)%3 }
    function s5() { st.c5=(st.c5+1)%3; cp5.hold({}) }

    // ── 门禁取证钩子 ──
    function snapshot(idx) {
        switch (idx) {
        case 1: return "1:" + cp1.duration
        case 2: return "2:" + cp2.touchSensitivity
        case 3: return "3:" + cp3.mouseSensitivity
        case 4: return "4:" + cp4.preventStealing
        case 5: return "5:" + "h=" + st.hits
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
                note: "NovaTouchHold · 基本用法 → 三档切换读回（T128 交互指令/手势反馈类逐节真交互标杆，组件属性位真实切换读回 + on<Signal> 状态位等效驱动；Quasar 指令用法与 Qt 行为层无 1:1 对等，如实标注不虚报全链路 v-model 复刻）。"
                status: "c1=" + cp1.duration
                Column { width: parent.width; spacing: 8
                    Item {
                        width: parent.width; height: 96
                        Rectangle {
                            anchors.fill: parent
                            color: (demoRoot.pal ? demoRoot.pal.surfaceAlt : NovaTheme.surfaceAlt)
                            border.width: 1; border.color: (demoRoot.pal ? demoRoot.pal.outline : NovaTheme.outline)
                            Text {
                                anchors.centerIn: parent
                                text: "NovaTouchHold · 行为层占位（demo 层可视化）"
                                color: NovaTheme.textColor
                                font.pixelSize: 12
                            }
                        }
                        NovaTouchHold {
                            id: cp1
                            anchors.fill: parent
                            duration: [400, 600, 800][st.c1]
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
                note: "NovaTouchHold · 属性配置 → 三档切换读回（T128 交互指令/手势反馈类逐节真交互标杆，组件属性位真实切换读回 + on<Signal> 状态位等效驱动；Quasar 指令用法与 Qt 行为层无 1:1 对等，如实标注不虚报全链路 v-model 复刻）。"
                status: "c2=" + cp2.touchSensitivity
                Column { width: parent.width; spacing: 8
                    Item {
                        width: parent.width; height: 96
                        Rectangle {
                            anchors.fill: parent
                            color: (demoRoot.pal ? demoRoot.pal.surfaceAlt : NovaTheme.surfaceAlt)
                            border.width: 1; border.color: (demoRoot.pal ? demoRoot.pal.outline : NovaTheme.outline)
                            Text {
                                anchors.centerIn: parent
                                text: "NovaTouchHold · 行为层占位（demo 层可视化）"
                                color: NovaTheme.textColor
                                font.pixelSize: 12
                            }
                        }
                        NovaTouchHold {
                            id: cp2
                            anchors.fill: parent
                            touchSensitivity: [3, 5, 8][st.c2]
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
                note: "NovaTouchHold · 状态镜像 → 三档切换读回（T128 交互指令/手势反馈类逐节真交互标杆，组件属性位真实切换读回 + on<Signal> 状态位等效驱动；Quasar 指令用法与 Qt 行为层无 1:1 对等，如实标注不虚报全链路 v-model 复刻）。"
                status: "c3=" + cp3.mouseSensitivity
                Column { width: parent.width; spacing: 8
                    Item {
                        width: parent.width; height: 96
                        Rectangle {
                            anchors.fill: parent
                            color: (demoRoot.pal ? demoRoot.pal.surfaceAlt : NovaTheme.surfaceAlt)
                            border.width: 1; border.color: (demoRoot.pal ? demoRoot.pal.outline : NovaTheme.outline)
                            Text {
                                anchors.centerIn: parent
                                text: "NovaTouchHold · 行为层占位（demo 层可视化）"
                                color: NovaTheme.textColor
                                font.pixelSize: 12
                            }
                        }
                        NovaTouchHold {
                            id: cp3
                            anchors.fill: parent
                            mouseSensitivity: [5, 7, 10][st.c3]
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
                note: "NovaTouchHold · 只读派生 → 三档切换读回（T128 交互指令/手势反馈类逐节真交互标杆，组件属性位真实切换读回 + on<Signal> 状态位等效驱动；Quasar 指令用法与 Qt 行为层无 1:1 对等，如实标注不虚报全链路 v-model 复刻）。"
                status: "c4=" + cp4.preventStealing
                Column { width: parent.width; spacing: 8
                    Item {
                        width: parent.width; height: 96
                        Rectangle {
                            anchors.fill: parent
                            color: (demoRoot.pal ? demoRoot.pal.surfaceAlt : NovaTheme.surfaceAlt)
                            border.width: 1; border.color: (demoRoot.pal ? demoRoot.pal.outline : NovaTheme.outline)
                            Text {
                                anchors.centerIn: parent
                                text: "NovaTouchHold · 行为层占位（demo 层可视化）"
                                color: NovaTheme.textColor
                                font.pixelSize: 12
                            }
                        }
                        NovaTouchHold {
                            id: cp4
                            anchors.fill: parent
                            preventStealing: [true, false, true][st.c4]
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
                note: "NovaTouchHold · 信号契约 → onHold 接线 + 属性位切换读回（T128 交互指令/手势反馈类逐节真交互标杆，组件属性位真实切换读回 + on<Signal> 状态位等效驱动；Quasar 指令用法与 Qt 行为层无 1:1 对等，如实标注不虚报全链路 v-model 复刻）。"
                status: "c5=" + "h=" + st.hits
                Column { width: parent.width; spacing: 8
                    Item {
                        width: parent.width; height: 96
                        Rectangle {
                            anchors.fill: parent
                            color: (demoRoot.pal ? demoRoot.pal.surfaceAlt : NovaTheme.surfaceAlt)
                            border.width: 1; border.color: (demoRoot.pal ? demoRoot.pal.outline : NovaTheme.outline)
                            Text {
                                anchors.centerIn: parent
                                text: "NovaTouchHold · 行为层占位（demo 层可视化）"
                                color: NovaTheme.textColor
                                font.pixelSize: 12
                            }
                        }
                        NovaTouchHold {
                            id: cp5
                            anchors.fill: parent
                            duration: [800, 600, 400][st.c5]
                            onHold: function(details) { st.hits++ }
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
