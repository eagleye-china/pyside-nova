// examples/resize_observer_demo/main.qml
// A 路铺开：状态机/切档/双 switch 上收 _kit/DemoHarness.qml（语义与门禁契约不变）。
// NovaResizeObserver · Quasar Usage 1 节「逐节真交互」标杆页（第⑨批手写，非生成物）。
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
    readonly property string componentName: "NovaResizeObserver"
    readonly property var sections: ["Usage"]
    property var cards: []
    Component.onCompleted: {
        demoRoot.cards = [c1]
        st.probes = [
            { get: function() { return "1:" + "db=" + ro1.debounce + "/ht=" + st.hits } }
        ]
    }

    // ── 逐节取证脚手架（共享 kit · 数据驱动）──
    DemoHarness {
        id: st
        count: 1
        steps: [3]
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
                    model: 1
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
                title: "01 · Usage"
                note: "Quasar QResizeObserver · Usage → debounce 三档 + onResize 接线 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c1=" + "db=" + ro1.debounce + "/ht=" + st.hits
                Column { width: parent.width; spacing: 8
                    Item {
                        width: parent.width; height: 1
                        NovaResizeObserver {
                            id: ro1
                            debounce: [50,100,200][st.at(1)]
                            onResize: function(w,h){ st.hit() }
                        }
                    }
                    Rectangle {
                        width: parent.width; height: 52
                        color: (demoRoot.pal ? demoRoot.pal.surfaceAlt : NovaTheme.surfaceAlt)
                        border.width: 1; border.color: (demoRoot.pal ? demoRoot.pal.outline : NovaTheme.outline)
                        Text {
                            anchors.centerIn: parent
                            text: "NovaResizeObserver · 0 尺寸隐形观察器 · demo 层可视化占位"
                            color: NovaTheme.textColor
                            font.pixelSize: 12
                        }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(1) }
                        NovaChip { text: "c1=" + st.at(1); dense: true; outlined: true }
                    }
                }
            }

        }
    }
}
