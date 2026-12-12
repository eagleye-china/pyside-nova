// examples/inner_loading_demo/main.qml
// NovaInnerLoading · Usage 2 节「逐节真交互」标杆页（T131 加载与异步进度反馈类手写，非生成物）。
// qmllint disable unqualified missing-property
import QtQuick
import Nova.Controls
import "../_kit"

Item {
    id: demoRoot
    property var pal: null
    readonly property string componentName: "NovaInnerLoading"
    readonly property var sections: ["Basic", "Label"]
    property var cards: []
    Component.onCompleted: demoRoot.cards = [c1, c2]

    QtObject {
        id: st
        property int c1: 0
        property int c2: 0
        property int hits: 0
    }

    function s1() { st.c1=(st.c1+1)%3 }
    function s2() { st.c2=(st.c2+1)%3 }

    function snapshot(idx) {
        switch (idx) {
        case 1: return "1:" + cp1.showing
        case 2: return "2:" + cp2.label
        default: return ""
        }
    }
    function exercise(idx) {
        switch (idx) {
        case 1: s1(); break
        case 2: s2(); break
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
                    model: 2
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
                status: "1:" + cp1.showing
                note: "NovaInnerLoading · Basic → 三档切换读回（T131 加载与异步进度反馈类逐节真交互标杆，组件属性位真实切换读回 + on<Signal> 状态位等效驱动；native-usage / Quasar upstream 两类事实源并列留档，Qt 无 1:1 对等，如实标注不虚报全链路 v-model 复刻）。"
                Column { width: parent.width; spacing: 8
                    NovaInnerLoading {
                        id: cp1
                        width: 220; height: 48
                        showing: [false, true, false][st.c1]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s1() }
                        NovaChip { text: "c1=" + st.c1; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c2; pal: demoRoot.pal
                title: "02 · Label"
                status: "2:" + cp2.label
                note: "NovaInnerLoading · Label → 三档切换读回（T131 加载与异步进度反馈类逐节真交互标杆，组件属性位真实切换读回 + on<Signal> 状态位等效驱动；native-usage / Quasar upstream 两类事实源并列留档，Qt 无 1:1 对等，如实标注不虚报全链路 v-model 复刻）。"
                Column { width: parent.width; spacing: 8
                    NovaInnerLoading {
                        id: cp2
                        width: 220; height: 48
                        label: ["加载中", "请稍候", "处理中"][st.c2]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s2() }
                        NovaChip { text: "c2=" + st.c2; dense: true; outlined: true }
                    }
                }
            }

        }
    }
}
