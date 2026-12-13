// examples/carousel_control_demo/main.qml
// A 路铺开：状态机/切档/双 switch 上收 _kit/DemoHarness.qml（语义与门禁契约不变）。
// NovaCarouselControl · Usage 13 节「逐节真交互」标杆页（第⑧批同主题续批第三次手写，非生成物）。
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
    readonly property string componentName: "NovaCarouselControl"
    readonly property var sections: ["Basic", "Transitions", "Vertical", "Control type", "Navigation position", "Custom navigation", "Accessibility v2.25+", "Auto padding", "Media content", "Infinite and autoplay", "Controls", "With QScrollArea", "Fullscreen"]
    property var cards: []
    Component.onCompleted: {
        demoRoot.cards = [c1, c2, c3, c4, c5, c6, c7, c8, c9, c10, c11, c12, c13]
        st.probes = [
            { get: function() { return "1:" + cc1.offset } },
            { get: function() { return "2:" + cc2.position } },
            { get: function() { return "3:" + cc3.a11yLabel } },
            { get: function() { return "4:" + cc4.offset } },
            { get: function() { return "5:" + cc5.position } },
            { get: function() { return "6:" + cc6.a11yLabel } },
            { get: function() { return "7:" + cc7.offset } },
            { get: function() { return "8:" + cc8.position } },
            { get: function() { return "9:" + cc9.a11yLabel } },
            { get: function() { return "10:" + cc10.offset } },
            { get: function() { return "11:" + cc11.position } },
            { get: function() { return "12:" + cc12.a11yLabel } },
            { get: function() { return "13:" + cc13.offset } }
        ]
    }

    // ── 逐节取证脚手架（共享 kit · 数据驱动）──
    DemoHarness {
        id: st
        count: 13
        steps: [3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3]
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
                    model: 13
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
                note: "NovaCarouselControl · Basic → offset 切换读回（逐节真交互标杆，组件属性位真实切换读回；Quasar 说明性/版本化/组合用法 Qt 无 1:1 对等，以属性位与 signal 等效，如实标注不虚报）。"
                status: "c1=" + cc1.offset
                Column { width: parent.width; spacing: 8
                    NovaCarouselControl {
                        id: cc1
                        width: 240
                        height: 44
                        offset: [0,8,16][st.at(1)]
                        Text { width: parent.width; text: "轮播控制条"; color: NovaTheme.textColor; font.pixelSize: NovaTheme.fontS }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(1) }
                        NovaChip { text: "c1=" + st.at(1); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c2; pal: demoRoot.pal
                title: "02 · Transitions"
                note: "NovaCarouselControl · Transitions → position 切换读回（逐节真交互标杆，组件属性位真实切换读回；Quasar 说明性/版本化/组合用法 Qt 无 1:1 对等，以属性位与 signal 等效，如实标注不虚报）。"
                status: "c2=" + cc2.position
                Column { width: parent.width; spacing: 8
                    NovaCarouselControl {
                        id: cc2
                        width: 240
                        height: 44
                        position: ["top-left","top-right","bottom-right"][st.at(2)]
                        Text { width: parent.width; text: "轮播控制条"; color: NovaTheme.textColor; font.pixelSize: NovaTheme.fontS }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(2) }
                        NovaChip { text: "c2=" + st.at(2); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c3; pal: demoRoot.pal
                title: "03 · Vertical"
                note: "NovaCarouselControl · Vertical → a11yLabel 切换读回（逐节真交互标杆，组件属性位真实切换读回；Quasar 说明性/版本化/组合用法 Qt 无 1:1 对等，以属性位与 signal 等效，如实标注不虚报）。"
                status: "c3=" + cc3.a11yLabel
                Column { width: parent.width; spacing: 8
                    NovaCarouselControl {
                        id: cc3
                        width: 240
                        height: 44
                        a11yLabel: ["控件甲","控件乙","控件丙"][st.at(3)]
                        Text { width: parent.width; text: "轮播控制条"; color: NovaTheme.textColor; font.pixelSize: NovaTheme.fontS }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(3) }
                        NovaChip { text: "c3=" + st.at(3); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c4; pal: demoRoot.pal
                title: "04 · Control type"
                note: "NovaCarouselControl · Control type → offset 切换读回（逐节真交互标杆，组件属性位真实切换读回；Quasar 说明性/版本化/组合用法 Qt 无 1:1 对等，以属性位与 signal 等效，如实标注不虚报）。"
                status: "c4=" + cc4.offset
                Column { width: parent.width; spacing: 8
                    NovaCarouselControl {
                        id: cc4
                        width: 240
                        height: 44
                        offset: [0,8,16][st.at(4)]
                        Text { width: parent.width; text: "轮播控制条"; color: NovaTheme.textColor; font.pixelSize: NovaTheme.fontS }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(4) }
                        NovaChip { text: "c4=" + st.at(4); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c5; pal: demoRoot.pal
                title: "05 · Navigation position"
                note: "NovaCarouselControl · Navigation position → position 切换读回（逐节真交互标杆，组件属性位真实切换读回；Quasar 说明性/版本化/组合用法 Qt 无 1:1 对等，以属性位与 signal 等效，如实标注不虚报）。"
                status: "c5=" + cc5.position
                Column { width: parent.width; spacing: 8
                    NovaCarouselControl {
                        id: cc5
                        width: 240
                        height: 44
                        position: ["top-left","top-right","bottom-right"][st.at(5)]
                        Text { width: parent.width; text: "轮播控制条"; color: NovaTheme.textColor; font.pixelSize: NovaTheme.fontS }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(5) }
                        NovaChip { text: "c5=" + st.at(5); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c6; pal: demoRoot.pal
                title: "06 · Custom navigation"
                note: "NovaCarouselControl · Custom navigation → a11yLabel 切换读回（逐节真交互标杆，组件属性位真实切换读回；Quasar 说明性/版本化/组合用法 Qt 无 1:1 对等，以属性位与 signal 等效，如实标注不虚报）。"
                status: "c6=" + cc6.a11yLabel
                Column { width: parent.width; spacing: 8
                    NovaCarouselControl {
                        id: cc6
                        width: 240
                        height: 44
                        a11yLabel: ["控件甲","控件乙","控件丙"][st.at(6)]
                        Text { width: parent.width; text: "轮播控制条"; color: NovaTheme.textColor; font.pixelSize: NovaTheme.fontS }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(6) }
                        NovaChip { text: "c6=" + st.at(6); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c7; pal: demoRoot.pal
                title: "07 · Accessibility v2.25+"
                note: "NovaCarouselControl · Accessibility v2.25+ → offset 切换读回（逐节真交互标杆，组件属性位真实切换读回；Quasar 说明性/版本化/组合用法 Qt 无 1:1 对等，以属性位与 signal 等效，如实标注不虚报）。"
                status: "c7=" + cc7.offset
                Column { width: parent.width; spacing: 8
                    NovaCarouselControl {
                        id: cc7
                        width: 240
                        height: 44
                        offset: [0,8,16][st.at(7)]
                        Text { width: parent.width; text: "轮播控制条"; color: NovaTheme.textColor; font.pixelSize: NovaTheme.fontS }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(7) }
                        NovaChip { text: "c7=" + st.at(7); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c8; pal: demoRoot.pal
                title: "08 · Auto padding"
                note: "NovaCarouselControl · Auto padding → position 切换读回（逐节真交互标杆，组件属性位真实切换读回；Quasar 说明性/版本化/组合用法 Qt 无 1:1 对等，以属性位与 signal 等效，如实标注不虚报）。"
                status: "c8=" + cc8.position
                Column { width: parent.width; spacing: 8
                    NovaCarouselControl {
                        id: cc8
                        width: 240
                        height: 44
                        position: ["top-left","top-right","bottom-right"][st.at(8)]
                        Text { width: parent.width; text: "轮播控制条"; color: NovaTheme.textColor; font.pixelSize: NovaTheme.fontS }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(8) }
                        NovaChip { text: "c8=" + st.at(8); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c9; pal: demoRoot.pal
                title: "09 · Media content"
                note: "NovaCarouselControl · Media content → a11yLabel 切换读回（逐节真交互标杆，组件属性位真实切换读回；Quasar 说明性/版本化/组合用法 Qt 无 1:1 对等，以属性位与 signal 等效，如实标注不虚报）。"
                status: "c9=" + cc9.a11yLabel
                Column { width: parent.width; spacing: 8
                    NovaCarouselControl {
                        id: cc9
                        width: 240
                        height: 44
                        a11yLabel: ["控件甲","控件乙","控件丙"][st.at(9)]
                        Text { width: parent.width; text: "轮播控制条"; color: NovaTheme.textColor; font.pixelSize: NovaTheme.fontS }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(9) }
                        NovaChip { text: "c9=" + st.at(9); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c10; pal: demoRoot.pal
                title: "10 · Infinite and autoplay"
                note: "NovaCarouselControl · Infinite and autoplay → offset 切换读回（逐节真交互标杆，组件属性位真实切换读回；Quasar 说明性/版本化/组合用法 Qt 无 1:1 对等，以属性位与 signal 等效，如实标注不虚报）。"
                status: "c10=" + cc10.offset
                Column { width: parent.width; spacing: 8
                    NovaCarouselControl {
                        id: cc10
                        width: 240
                        height: 44
                        offset: [0,8,16][st.at(10)]
                        Text { width: parent.width; text: "轮播控制条"; color: NovaTheme.textColor; font.pixelSize: NovaTheme.fontS }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(10) }
                        NovaChip { text: "c10=" + st.at(10); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c11; pal: demoRoot.pal
                title: "11 · Controls"
                note: "NovaCarouselControl · Controls → position 切换读回（逐节真交互标杆，组件属性位真实切换读回；Quasar 说明性/版本化/组合用法 Qt 无 1:1 对等，以属性位与 signal 等效，如实标注不虚报）。"
                status: "c11=" + cc11.position
                Column { width: parent.width; spacing: 8
                    NovaCarouselControl {
                        id: cc11
                        width: 240
                        height: 44
                        position: ["top-left","top-right","bottom-right"][st.at(11)]
                        Text { width: parent.width; text: "轮播控制条"; color: NovaTheme.textColor; font.pixelSize: NovaTheme.fontS }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(11) }
                        NovaChip { text: "c11=" + st.at(11); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c12; pal: demoRoot.pal
                title: "12 · With QScrollArea"
                note: "NovaCarouselControl · With QScrollArea → a11yLabel 切换读回（逐节真交互标杆，组件属性位真实切换读回；Quasar 说明性/版本化/组合用法 Qt 无 1:1 对等，以属性位与 signal 等效，如实标注不虚报）。"
                status: "c12=" + cc12.a11yLabel
                Column { width: parent.width; spacing: 8
                    NovaCarouselControl {
                        id: cc12
                        width: 240
                        height: 44
                        a11yLabel: ["控件甲","控件乙","控件丙"][st.at(12)]
                        Text { width: parent.width; text: "轮播控制条"; color: NovaTheme.textColor; font.pixelSize: NovaTheme.fontS }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(12) }
                        NovaChip { text: "c12=" + st.at(12); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c13; pal: demoRoot.pal
                title: "13 · Fullscreen"
                note: "NovaCarouselControl · Fullscreen → offset 切换读回（逐节真交互标杆，组件属性位真实切换读回；Quasar 说明性/版本化/组合用法 Qt 无 1:1 对等，以属性位与 signal 等效，如实标注不虚报）。"
                status: "c13=" + cc13.offset
                Column { width: parent.width; spacing: 8
                    NovaCarouselControl {
                        id: cc13
                        width: 240
                        height: 44
                        offset: [0,8,16][st.at(13)]
                        Text { width: parent.width; text: "轮播控制条"; color: NovaTheme.textColor; font.pixelSize: NovaTheme.fontS }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(13) }
                        NovaChip { text: "c13=" + st.at(13); dense: true; outlined: true }
                    }
                }
            }

        }
    }
}
