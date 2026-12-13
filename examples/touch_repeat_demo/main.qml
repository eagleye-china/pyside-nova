// examples/touch_repeat_demo/main.qml
// A 路铺开：状态机/切档/双 switch 上收 _kit/DemoHarness.qml（语义与门禁契约不变）。
// NovaTouchRepeat · Usage 6 节「逐节真交互」标杆页（T128 第⑧批同主题续批第四次手写，非生成物）。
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
    readonly property string componentName: "NovaTouchRepeat"
    readonly property var sections: ["基本用法", "属性配置", "状态镜像", "只读派生", "信号契约", "方法契约"]
    property var cards: []
    Component.onCompleted: {
        demoRoot.cards = [c1, c2, c3, c4, c5, c6]
        st.probes = [
            { get: function() { return "1:" + cp1.delays } },
            { get: function() { return "2:" + cp2.keyRepeat } },
            { get: function() { return "3:" + cp3.keys } },
            { get: function() { return "4:" + cp4._active } },
            { get: function() { return "5:" + "h=" + st.hits } },
            { get: function() { return "6:" + cp6.delays } }
        ]
        st.effects = [
            null,
            null,
            null,
            null,
            function() { cp5.repeat({}) },
            function() { cp6._fire(); cp6._stop() }
        ]
    }

    // ── 逐节取证脚手架（共享 kit · 数据驱动）──
    DemoHarness {
        id: st
        count: 6
        steps: [3, 3, 3, 3, 3, 3]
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
                title: "01 · 基本用法"
                note: "NovaTouchRepeat · 基本用法 → 三档切换读回（T128 交互指令/手势反馈类逐节真交互标杆，组件属性位真实切换读回 + on<Signal> 状态位等效驱动；Quasar 指令用法与 Qt 行为层无 1:1 对等，如实标注不虚报全链路 v-model 复刻）。"
                status: "c1=" + cp1.delays
                Column { width: parent.width; spacing: 8
                    Item {
                        width: parent.width; height: 96
                        Rectangle {
                            anchors.fill: parent
                            color: (demoRoot.pal ? demoRoot.pal.surfaceAlt : NovaTheme.surfaceAlt)
                            border.width: 1; border.color: (demoRoot.pal ? demoRoot.pal.outline : NovaTheme.outline)
                            Text {
                                anchors.centerIn: parent
                                text: "NovaTouchRepeat · 行为层占位（demo 层可视化）"
                                color: NovaTheme.textColor
                                font.pixelSize: 12
                            }
                        }
                        NovaTouchRepeat {
                            id: cp1
                            anchors.fill: parent
                            delays: ["0:600:300", "0:400:200", "0:800:400"][st.at(1)]
                        }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(1) }
                        NovaChip { text: "c1=" + st.at(1); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c2; pal: demoRoot.pal
                title: "02 · 属性配置"
                note: "NovaTouchRepeat · 属性配置 → 三档切换读回（T128 交互指令/手势反馈类逐节真交互标杆，组件属性位真实切换读回 + on<Signal> 状态位等效驱动；Quasar 指令用法与 Qt 行为层无 1:1 对等，如实标注不虚报全链路 v-model 复刻）。"
                status: "c2=" + cp2.keyRepeat
                Column { width: parent.width; spacing: 8
                    Item {
                        width: parent.width; height: 96
                        Rectangle {
                            anchors.fill: parent
                            color: (demoRoot.pal ? demoRoot.pal.surfaceAlt : NovaTheme.surfaceAlt)
                            border.width: 1; border.color: (demoRoot.pal ? demoRoot.pal.outline : NovaTheme.outline)
                            Text {
                                anchors.centerIn: parent
                                text: "NovaTouchRepeat · 行为层占位（demo 层可视化）"
                                color: NovaTheme.textColor
                                font.pixelSize: 12
                            }
                        }
                        NovaTouchRepeat {
                            id: cp2
                            anchors.fill: parent
                            keyRepeat: [false, true, false][st.at(2)]
                        }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(2) }
                        NovaChip { text: "c2=" + st.at(2); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c3; pal: demoRoot.pal
                title: "03 · 状态镜像"
                note: "NovaTouchRepeat · 状态镜像 → 三档切换读回（T128 交互指令/手势反馈类逐节真交互标杆，组件属性位真实切换读回 + on<Signal> 状态位等效驱动；Quasar 指令用法与 Qt 行为层无 1:1 对等，如实标注不虚报全链路 v-model 复刻）。"
                status: "c3=" + cp3.keys
                Column { width: parent.width; spacing: 8
                    Item {
                        width: parent.width; height: 96
                        Rectangle {
                            anchors.fill: parent
                            color: (demoRoot.pal ? demoRoot.pal.surfaceAlt : NovaTheme.surfaceAlt)
                            border.width: 1; border.color: (demoRoot.pal ? demoRoot.pal.outline : NovaTheme.outline)
                            Text {
                                anchors.centerIn: parent
                                text: "NovaTouchRepeat · 行为层占位（demo 层可视化）"
                                color: NovaTheme.textColor
                                font.pixelSize: 12
                            }
                        }
                        NovaTouchRepeat {
                            id: cp3
                            anchors.fill: parent
                            keys: [[], [32], [32,13]][st.at(3)]
                        }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(3) }
                        NovaChip { text: "c3=" + st.at(3); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c4; pal: demoRoot.pal
                title: "04 · 只读派生"
                note: "NovaTouchRepeat · 只读派生 → 三档切换读回（T128 交互指令/手势反馈类逐节真交互标杆，组件属性位真实切换读回 + on<Signal> 状态位等效驱动；Quasar 指令用法与 Qt 行为层无 1:1 对等，如实标注不虚报全链路 v-model 复刻）。"
                status: "c4=" + cp4._active
                Column { width: parent.width; spacing: 8
                    Item {
                        width: parent.width; height: 96
                        Rectangle {
                            anchors.fill: parent
                            color: (demoRoot.pal ? demoRoot.pal.surfaceAlt : NovaTheme.surfaceAlt)
                            border.width: 1; border.color: (demoRoot.pal ? demoRoot.pal.outline : NovaTheme.outline)
                            Text {
                                anchors.centerIn: parent
                                text: "NovaTouchRepeat · 行为层占位（demo 层可视化）"
                                color: NovaTheme.textColor
                                font.pixelSize: 12
                            }
                        }
                        NovaTouchRepeat {
                            id: cp4
                            anchors.fill: parent
                            _active: [false, true, false][st.at(4)]
                        }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(4) }
                        NovaChip { text: "c4=" + st.at(4); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c5; pal: demoRoot.pal
                title: "05 · 信号契约"
                note: "NovaTouchRepeat · 信号契约 → onRepeat 接线 + 属性位切换读回（T128 交互指令/手势反馈类逐节真交互标杆，组件属性位真实切换读回 + on<Signal> 状态位等效驱动；Quasar 指令用法与 Qt 行为层无 1:1 对等，如实标注不虚报全链路 v-model 复刻）。"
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
                                text: "NovaTouchRepeat · 行为层占位（demo 层可视化）"
                                color: NovaTheme.textColor
                                font.pixelSize: 12
                            }
                        }
                        NovaTouchRepeat {
                            id: cp5
                            anchors.fill: parent
                            _count: [0, 1, 2][st.at(5)]
                            onRepeat: function(details) { st.hit() }
                        }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(5) }
                        NovaChip { text: "c5=" + st.at(5); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c6; pal: demoRoot.pal
                title: "06 · 方法契约"
                note: "NovaTouchRepeat · 方法契约 → 方法驱动 + 属性位切换读回（T128 交互指令/手势反馈类逐节真交互标杆，组件属性位真实切换读回 + on<Signal> 状态位等效驱动；Quasar 指令用法与 Qt 行为层无 1:1 对等，如实标注不虚报全链路 v-model 复刻）。"
                status: "c6=" + cp6.delays
                Column { width: parent.width; spacing: 8
                    Item {
                        width: parent.width; height: 96
                        Rectangle {
                            anchors.fill: parent
                            color: (demoRoot.pal ? demoRoot.pal.surfaceAlt : NovaTheme.surfaceAlt)
                            border.width: 1; border.color: (demoRoot.pal ? demoRoot.pal.outline : NovaTheme.outline)
                            Text {
                                anchors.centerIn: parent
                                text: "NovaTouchRepeat · 行为层占位（demo 层可视化）"
                                color: NovaTheme.textColor
                                font.pixelSize: 12
                            }
                        }
                        NovaTouchRepeat {
                            id: cp6
                            anchors.fill: parent
                            delays: ["0:800:400", "0:400:200", "0:600:300"][st.at(6)]
                        }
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
