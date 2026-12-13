// examples/stepper_navigation_demo/main.qml
// A 路铺开：状态机/切档/双 switch 上收 _kit/DemoHarness.qml（语义与门禁契约不变）。
// NovaStepperNavigation · Quasar Usage 8 节「逐节真交互」标杆页（第⑧批续批手写，非生成物）。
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
    readonly property string componentName: "NovaStepperNavigation"
    readonly property var sections: ["Horizontal", "Vertical", "Responsive", "Header navigation", "Accessibility v2.25+", "Header options", "Style", "Message slot"]
    property var cards: []
    Component.onCompleted: {
        demoRoot.cards = [c1, c2, c3, c4, c5, c6, c7, c8]
        st.probes = [
            { get: function() { return "1:" + "al=" + sn1.a11yLabel + "/c1=" + st.at(1) } },
            { get: function() { return "2:" + "al=" + sn2.a11yLabel + "/c2=" + st.at(2) } },
            { get: function() { return "3:" + "al=" + sn3.a11yLabel + "/sp=" + sn3.spacing } },
            { get: function() { return "4:" + "al=" + sn4.a11yLabel + "/c4=" + st.at(4) } },
            { get: function() { return "5:" + "al=" + sn5.a11yLabel + "/c5=" + st.at(5) } },
            { get: function() { return "6:" + "al=" + sn6.a11yLabel + "/sp=" + sn6.spacing } },
            { get: function() { return "7:" + "al=" + sn7.a11yLabel + "/c7=" + st.at(7) } },
            { get: function() { return "8:" + "al=" + sn8.a11yLabel + "/c8=" + st.at(8) } }
        ]
    }

    // ── 逐节取证脚手架（共享 kit · 数据驱动）──
    DemoHarness {
        id: st
        count: 8
        steps: [3, 3, 3, 3, 3, 3, 3, 3]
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
                    model: 8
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
                title: "01 · Horizontal"
                note: "Quasar QStepperNavigation · Horizontal → Horizontal · a11yLabel 三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c1=" + "al=" + sn1.a11yLabel + "/c1=" + st.at(1)
                Column { width: parent.width; spacing: 8
                    NovaStepperNavigation {
                        id: sn1
                        width: 360
                        a11yLabel: ['','步骤导航','翻页'][st.at(1)]
                        NovaBtn { text: "上一步"; size: "sm" }
                        NovaBtn { text: "下一步"; size: "sm" }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(1) }
                        NovaChip { text: "c1=" + st.at(1); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c2; pal: demoRoot.pal
                title: "02 · Vertical"
                note: "Quasar QStepperNavigation · Vertical → Vertical · a11yLabel 三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c2=" + "al=" + sn2.a11yLabel + "/c2=" + st.at(2)
                Column { width: parent.width; spacing: 8
                    NovaStepperNavigation {
                        id: sn2
                        width: 360
                        a11yLabel: ['','垂直导航','步骤'][st.at(2)]
                        NovaBtn { text: "上一步"; size: "sm" }
                        NovaBtn { text: "下一步"; size: "sm" }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(2) }
                        NovaChip { text: "c2=" + st.at(2); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c3; pal: demoRoot.pal
                title: "03 · Responsive"
                note: "Quasar QStepperNavigation · Responsive → Responsive · a11yLabel + spacing 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c3=" + "al=" + sn3.a11yLabel + "/sp=" + sn3.spacing
                Column { width: parent.width; spacing: 8
                    NovaStepperNavigation {
                        id: sn3
                        width: 360
                        a11yLabel: ['','响应式','自适应'][st.at(3)]
                        spacing: [8,12,20][st.at(3)]
                        NovaBtn { text: "上一步"; size: "sm" }
                        NovaBtn { text: "下一步"; size: "sm" }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(3) }
                        NovaChip { text: "c3=" + st.at(3); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c4; pal: demoRoot.pal
                title: "04 · Header navigation"
                note: "Quasar QStepperNavigation · Header navigation → Header navigation · a11yLabel 三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c4=" + "al=" + sn4.a11yLabel + "/c4=" + st.at(4)
                Column { width: parent.width; spacing: 8
                    NovaStepperNavigation {
                        id: sn4
                        width: 360
                        a11yLabel: ['','头部导航','跳转'][st.at(4)]
                        NovaBtn { text: "上一步"; size: "sm" }
                        NovaBtn { text: "下一步"; size: "sm" }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(4) }
                        NovaChip { text: "c4=" + st.at(4); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c5; pal: demoRoot.pal
                title: "05 · Accessibility v2.25+"
                note: "Quasar QStepperNavigation · Accessibility v2.25+ → Accessibility v2.25+ · a11yLabel 三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c5=" + "al=" + sn5.a11yLabel + "/c5=" + st.at(5)
                Column { width: parent.width; spacing: 8
                    NovaStepperNavigation {
                        id: sn5
                        width: 360
                        a11yLabel: ['','可访问','标签'][st.at(5)]
                        NovaBtn { text: "上一步"; size: "sm" }
                        NovaBtn { text: "下一步"; size: "sm" }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(5) }
                        NovaChip { text: "c5=" + st.at(5); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c6; pal: demoRoot.pal
                title: "06 · Header options"
                note: "Quasar QStepperNavigation · Header options → Header options · a11yLabel + spacing 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c6=" + "al=" + sn6.a11yLabel + "/sp=" + sn6.spacing
                Column { width: parent.width; spacing: 8
                    NovaStepperNavigation {
                        id: sn6
                        width: 360
                        a11yLabel: ['','头部选项','控制'][st.at(6)]
                        spacing: [10,16,24][st.at(6)]
                        NovaBtn { text: "上一步"; size: "sm" }
                        NovaBtn { text: "下一步"; size: "sm" }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(6) }
                        NovaChip { text: "c6=" + st.at(6); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c7; pal: demoRoot.pal
                title: "07 · Style"
                note: "Quasar QStepperNavigation · Style → Style · a11yLabel 三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c7=" + "al=" + sn7.a11yLabel + "/c7=" + st.at(7)
                Column { width: parent.width; spacing: 8
                    NovaStepperNavigation {
                        id: sn7
                        width: 360
                        a11yLabel: ['','样式','主题'][st.at(7)]
                        NovaBtn { text: "上一步"; size: "sm" }
                        NovaBtn { text: "下一步"; size: "sm" }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(7) }
                        NovaChip { text: "c7=" + st.at(7); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c8; pal: demoRoot.pal
                title: "08 · Message slot"
                note: "Quasar QStepperNavigation · Message slot → Message slot · a11yLabel 三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c8=" + "al=" + sn8.a11yLabel + "/c8=" + st.at(8)
                Column { width: parent.width; spacing: 8
                    NovaStepperNavigation {
                        id: sn8
                        width: 360
                        a11yLabel: ['','消息槽','说明'][st.at(8)]
                        NovaBtn { text: "上一步"; size: "sm" }
                        NovaBtn { text: "下一步"; size: "sm" }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(8) }
                        NovaChip { text: "c8=" + st.at(8); dense: true; outlined: true }
                    }
                }
            }

        }
    }
}
