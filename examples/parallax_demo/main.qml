// examples/parallax_demo/main.qml
// A 路铺开：状态机/切档/双 switch 上收 _kit/DemoHarness.qml（语义与门禁契约不变）。
// NovaParallax · Quasar Usage 5 节「逐节真交互」标杆页（第⑨批手写，非生成物）。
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
    readonly property string componentName: "NovaParallax"
    readonly property var sections: ["Image background", "Video background", "Custom speed", "Using slot", "Refreshing v2.32+"]
    property var cards: []
    Component.onCompleted: {
        demoRoot.cards = [c1, c2, c3, c4, c5]
        st.probes = [
            { get: function() { return "1:" + "sp=" + px1.speed } },
            { get: function() { return "2:" + "vb=" + px2.videoBackground } },
            { get: function() { return "3:" + "sp=" + px3.speed + "/pr=" + px3.progress } },
            { get: function() { return "4:" + "rf=" + px4.refreshing + "/c4=" + st.at(4) } },
            { get: function() { return "5:" + "rf=" + px5.refreshing + "/vb=" + px5.videoBackground } }
        ]
    }

    // ── 逐节取证脚手架（共享 kit · 数据驱动）──
    DemoHarness {
        id: st
        count: 5
        steps: [3, 2, 3, 2, 2]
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
                title: "01 · Image background"
                note: "Quasar QParallax · Image background → Image background · speed 三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c1=" + "sp=" + px1.speed
                Column { width: parent.width; spacing: 8
                    NovaParallax {
                        id: px1
                        width: 360; height: 120
                        speed: [1.0,0.5,0.2][st.at(1)]
                        Text { width: parent.width; text: "视差前景内容 · 默认槽注入"; color: NovaTheme.textColor }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(1) }
                        NovaChip { text: "c1=" + st.at(1); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c2; pal: demoRoot.pal
                title: "02 · Video background"
                note: "Quasar QParallax · Video background → Video background · 平台适配位 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c2=" + "vb=" + px2.videoBackground
                Column { width: parent.width; spacing: 8
                    NovaParallax {
                        id: px2
                        width: 360; height: 120
                        videoBackground: st.at(2)===1
                        Text { width: parent.width; text: "视差前景内容 · 默认槽注入"; color: NovaTheme.textColor }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(2) }
                        NovaChip { text: "c2=" + st.at(2); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c3; pal: demoRoot.pal
                title: "03 · Custom speed"
                note: "Quasar QParallax · Custom speed → Custom speed · speed + progress 只读派生 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c3=" + "sp=" + px3.speed + "/pr=" + px3.progress
                Column { width: parent.width; spacing: 8
                    NovaParallax {
                        id: px3
                        width: 360; height: 120
                        speed: [1.0,0.75,0.4][st.at(3)]
                        Text { width: parent.width; text: "视差前景内容 · 默认槽注入"; color: NovaTheme.textColor }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(3) }
                        NovaChip { text: "c3=" + st.at(3); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c4; pal: demoRoot.pal
                title: "04 · Using slot"
                note: "Quasar QParallax · Using slot → Using slot · refreshing 能力位 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c4=" + "rf=" + px4.refreshing + "/c4=" + st.at(4)
                Column { width: parent.width; spacing: 8
                    NovaParallax {
                        id: px4
                        width: 360; height: 120
                        refreshing: st.at(4)===1
                        Text { width: parent.width; text: "视差前景内容 · 默认槽注入"; color: NovaTheme.textColor }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(4) }
                        NovaChip { text: "c4=" + st.at(4); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c5; pal: demoRoot.pal
                title: "05 · Refreshing v2.32+"
                note: "Quasar QParallax · Refreshing v2.32+ → Refreshing v2.32+ · 能力位读回 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c5=" + "rf=" + px5.refreshing + "/vb=" + px5.videoBackground
                Column { width: parent.width; spacing: 8
                    NovaParallax {
                        id: px5
                        width: 360; height: 120
                        refreshing: st.at(5)===1
                        Text { width: parent.width; text: "视差前景内容 · 默认槽注入"; color: NovaTheme.textColor }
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
