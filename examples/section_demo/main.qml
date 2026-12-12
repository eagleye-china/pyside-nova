// examples/section_demo/main.qml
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
    Component.onCompleted: demoRoot.cards = [c1, c2, c3, c4]

    QtObject {
        id: st
        property int c1: 0
        property int c2: 0
        property int c3: 0
        property int c4: 0
        property int hits: 0
    }

    function s1() { st.c1=(st.c1+1)%3 }
    function s2() { st.c2=(st.c2+1)%3 }
    function s3() { st.c3=(st.c3+1)%3 }
    function s4() { st.c4=(st.c4+1)%3 }

    function snapshot(idx) {
        switch (idx) {
        case 1: return "1:" + cp1.title + ":c=" + st.c1
        case 2: return "2:" + cp2.padding + ":c=" + st.c2
        case 3: return "3:" + cp3.spacing + ":c=" + st.c3
        case 4: return "4:" + cp4.dividerColor + ":c=" + st.c4
        default: return ""
        }
    }
    function exercise(idx) {
        switch (idx) {
        case 1: s1(); break
        case 2: s2(); break
        case 3: s3(); break
        case 4: s4(); break
        }
    }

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
                status: "1:" + cp1.title + ":c=" + st.c1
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
                            title: ["A", "B", "C"][st.c1]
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
                status: "2:" + cp2.padding + ":c=" + st.c2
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
                            padding: [8, 16, 24][st.c2]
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
                status: "3:" + cp3.spacing + ":c=" + st.c3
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
                            spacing: [4, 8, 12][st.c3]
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
                status: "4:" + cp4.dividerColor + ":c=" + st.c4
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
                            dividerColor: ["#E3E5EB", "#FF0000", "#00FF00"][st.c4]
                        }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s4() }
                        NovaChip { text: "c4=" + st.c4; dense: true; outlined: true }
                    }
                }
            }

        }
    }
}
