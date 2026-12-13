// examples/section_demo/main.qml
// A 路铺开：状态机/切档/双 switch 上收 _kit/DemoHarness.qml（语义与门禁契约不变）。
// NovaSection · Usage 4 节「逐节真交互」标杆页（T133 网格与布局容器类手写，非生成物）。
// qmllint disable unqualified missing-property
import QtQuick
import Nova.Services
import Nova.Controls
import "../_kit"

Item {
    id: demoRoot
    property var pal: null
    readonly property string componentName: "NovaSection"
    readonly property var sections: ["基本用法", "属性配置", "状态镜像", "只读派生"]
    property var cards: []
    Component.onCompleted: {
        demoRoot.cards = [c1, c2, c3, c4]
        st.probes = [
            { get: function() { return "1:" + cp1.title + ":c=" + st.at(1) } },
            { get: function() { return "2:" + cp2.padding + ":c=" + st.at(2) } },
            { get: function() { return "3:" + cp3.spacing + ":c=" + st.at(3) } },
            { get: function() { return "4:" + cp4.dividerColor + ":c=" + st.at(4) } }
        ]
    }

    DemoHarness {
        id: st
        count: 4
        steps: [3, 3, 3, 3]
    }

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
                    model: 4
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
                status: "1:" + cp1.title + ":c=" + st.at(1)
                note: "NovaSection（可视 Item 真实实例 + visual 占位） · 基本用法 → 三档切换读回（T133 网格与布局容器类逐节真交互标杆，可视 Item 组件属性位三档切换读回 + 契约实有方法驱动 + 状态位计数等效驱动；native-usage 自研契约事实源与 Quasar dev 示例目录并列留档，六项 404 如实标注、不混为 1:1；受控语义坑位 22 等效驱动，不宣称全链路 v-model 复刻）。"
                Column { width: parent.width; spacing: 8
                    Item { width: 260; height: 40
                        Rectangle { anchors.fill: parent; radius: 4
                            color: (demoRoot.pal ? demoRoot.pal.surfaceAlt : NovaTheme.surfaceAlt)
                            border.width: 1; border.color: (demoRoot.pal ? demoRoot.pal.outline : NovaTheme.outline)
                        }
                        NovaSection {
                            id: cp1
                            width: 240; height: 32; anchors.centerIn: parent
                            title: ["A", "B", "C"][st.at(1)]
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
                status: "2:" + cp2.padding + ":c=" + st.at(2)
                note: "NovaSection（可视 Item 真实实例 + visual 占位） · 属性配置 → 三档切换读回（T133 网格与布局容器类逐节真交互标杆，可视 Item 组件属性位三档切换读回 + 契约实有方法驱动 + 状态位计数等效驱动；native-usage 自研契约事实源与 Quasar dev 示例目录并列留档，六项 404 如实标注、不混为 1:1；受控语义坑位 22 等效驱动，不宣称全链路 v-model 复刻）。"
                Column { width: parent.width; spacing: 8
                    Item { width: 260; height: 40
                        Rectangle { anchors.fill: parent; radius: 4
                            color: (demoRoot.pal ? demoRoot.pal.surfaceAlt : NovaTheme.surfaceAlt)
                            border.width: 1; border.color: (demoRoot.pal ? demoRoot.pal.outline : NovaTheme.outline)
                        }
                        NovaSection {
                            id: cp2
                            width: 240; height: 32; anchors.centerIn: parent
                            padding: [8, 16, 24][st.at(2)]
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
                status: "3:" + cp3.spacing + ":c=" + st.at(3)
                note: "NovaSection（可视 Item 真实实例 + visual 占位） · 状态镜像 → 三档切换读回（T133 网格与布局容器类逐节真交互标杆，可视 Item 组件属性位三档切换读回 + 契约实有方法驱动 + 状态位计数等效驱动；native-usage 自研契约事实源与 Quasar dev 示例目录并列留档，六项 404 如实标注、不混为 1:1；受控语义坑位 22 等效驱动，不宣称全链路 v-model 复刻）。"
                Column { width: parent.width; spacing: 8
                    Item { width: 260; height: 40
                        Rectangle { anchors.fill: parent; radius: 4
                            color: (demoRoot.pal ? demoRoot.pal.surfaceAlt : NovaTheme.surfaceAlt)
                            border.width: 1; border.color: (demoRoot.pal ? demoRoot.pal.outline : NovaTheme.outline)
                        }
                        NovaSection {
                            id: cp3
                            width: 240; height: 32; anchors.centerIn: parent
                            spacing: [4, 8, 12][st.at(3)]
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
                status: "4:" + cp4.dividerColor + ":c=" + st.at(4)
                note: "NovaSection（可视 Item 真实实例 + visual 占位） · 只读派生 → 三档切换读回（T133 网格与布局容器类逐节真交互标杆，可视 Item 组件属性位三档切换读回 + 契约实有方法驱动 + 状态位计数等效驱动；native-usage 自研契约事实源与 Quasar dev 示例目录并列留档，六项 404 如实标注、不混为 1:1；受控语义坑位 22 等效驱动，不宣称全链路 v-model 复刻）。"
                Column { width: parent.width; spacing: 8
                    Item { width: 260; height: 40
                        Rectangle { anchors.fill: parent; radius: 4
                            color: (demoRoot.pal ? demoRoot.pal.surfaceAlt : NovaTheme.surfaceAlt)
                            border.width: 1; border.color: (demoRoot.pal ? demoRoot.pal.outline : NovaTheme.outline)
                        }
                        NovaSection {
                            id: cp4
                            width: 240; height: 32; anchors.centerIn: parent
                            dividerColor: ["#E3E5EB", "#FF0000", "#00FF00"][st.at(4)]
                        }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(4) }
                        NovaChip { text: "c4=" + st.at(4); dense: true; outlined: true }
                    }
                }
            }

        }
    }
}
