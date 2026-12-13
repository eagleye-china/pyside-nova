// examples/compare_demo/main.qml
// A 路铺开：状态机/切档/双 switch 上收 _kit/DemoHarness.qml（语义与门禁契约不变）。
// NovaCompare · Usage 5 节「逐节真交互」标杆页（T129 媒体与富内容展示类手写，非生成物）。
// 规格：每节 = 真实组件实例 + 可操作控件 + 状态行可见反馈 + on<Signal> 接线；
//   页级 snapshot(idx)/exercise(idx) 供门禁真机逐节取证，演练按钮与 exercise 同路径。
// qmllint disable unqualified missing-property
import QtQuick
import Nova.Services
import Nova.Controls
import Nova.Composite.LayoutShell
import "../_kit"

Item {
    id: demoRoot
    property var pal: null
    readonly property string componentName: "NovaCompare"
    readonly property var sections: ["基本用法", "属性配置", "只读派生", "信号契约", "方法契约"]
    property var cards: []
    Component.onCompleted: {
        demoRoot.cards = [c1, c2, c3, c4, c5]
        st.probes = [
            { get: function() { return "1:" + cp1.showControl } },
            { get: function() { return "2:" + cp2.showFooter } },
            { get: function() { return "3:" + cp3.controlHeight } },
            { get: function() { return "4:" + "h=" + st.hits } },
            { get: function() { return "5:" + cp5.divider } }
        ]
        st.effects = [
            null,
            null,
            null,
            function() { cp4.syncScrollToggled(true) },
            function() { cp5.toggleSyncScroll() }
        ]
    }

    DemoHarness {
        id: st
        count: 5
        steps: [3, 3, 3, 3, 3]
    }

    // ── 逐节交互（属性位绑定 st.cN，切换即读回）──

    function snapshot(idx) { return st.snap(idx) }
    function exercise(idx) { st.step(idx) }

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
                note: "NovaCompare · 基本用法 → 三档切换读回（T129 媒体与富内容展示类逐节真交互标杆，组件属性位真实切换读回 + on<Signal> 状态位等效驱动；native-usage 自研契约事实源，Quasar 指令/组件用法与 Qt 无 1:1 对等，如实标注不虚报全链路 v-model 复刻）。"
                status: "c1=" + cp1.showControl
                Column { width: parent.width; spacing: 8
                        NovaCompare {
                            id: cp1
                            width: 280; height: 56
                            showControl: [false, true, false][st.at(1)]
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
                note: "NovaCompare · 属性配置 → 三档切换读回（T129 媒体与富内容展示类逐节真交互标杆，组件属性位真实切换读回 + on<Signal> 状态位等效驱动；native-usage 自研契约事实源，Quasar 指令/组件用法与 Qt 无 1:1 对等，如实标注不虚报全链路 v-model 复刻）。"
                status: "c2=" + cp2.showFooter
                Column { width: parent.width; spacing: 8
                        NovaCompare {
                            id: cp2
                            width: 280; height: 56
                            showFooter: [false, true, false][st.at(2)]
                        }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(2) }
                        NovaChip { text: "c2=" + st.at(2); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c3; pal: demoRoot.pal
                title: "03 · 只读派生"
                note: "NovaCompare · 只读派生 → 三档切换读回（T129 媒体与富内容展示类逐节真交互标杆，组件属性位真实切换读回 + on<Signal> 状态位等效驱动；native-usage 自研契约事实源，Quasar 指令/组件用法与 Qt 无 1:1 对等，如实标注不虚报全链路 v-model 复刻）。"
                status: "c3=" + cp3.controlHeight
                Column { width: parent.width; spacing: 8
                        NovaCompare {
                            id: cp3
                            width: 280; height: 56
                            controlHeight: [32, 44, 56][st.at(3)]
                        }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(3) }
                        NovaChip { text: "c3=" + st.at(3); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c4; pal: demoRoot.pal
                title: "04 · 信号契约"
                note: "NovaCompare · 信号契约 → onSyncScrollToggled 接线 + 属性位切换读回（T129 媒体与富内容展示类逐节真交互标杆，组件属性位真实切换读回 + on<Signal> 状态位等效驱动；native-usage 自研契约事实源，Quasar 指令/组件用法与 Qt 无 1:1 对等，如实标注不虚报全链路 v-model 复刻）。"
                status: "c4=" + "h=" + st.hits
                Column { width: parent.width; spacing: 8
                        NovaCompare {
                            id: cp4
                            width: 280; height: 56
                            syncScroll: [false, true, false][st.at(4)]
                            onSyncScrollToggled: function() { st.hit() }
                        }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(4) }
                        NovaChip { text: "c4=" + st.at(4); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c5; pal: demoRoot.pal
                title: "05 · 方法契约"
                note: "NovaCompare · 方法契约 → 方法驱动 + 属性位切换读回（T129 媒体与富内容展示类逐节真交互标杆，组件属性位真实切换读回 + on<Signal> 状态位等效驱动；native-usage 自研契约事实源，Quasar 指令/组件用法与 Qt 无 1:1 对等，如实标注不虚报全链路 v-model 复刻）。"
                status: "c5=" + cp5.divider
                Column { width: parent.width; spacing: 8
                        NovaCompare {
                            id: cp5
                            width: 280; height: 56
                            divider: [false, true, false][st.at(5)]
                        }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(5) }
                        NovaChip { text: "c5=" + st.at(5); dense: true; outlined: true }
                    }
                }
            }

        }
    }
}
