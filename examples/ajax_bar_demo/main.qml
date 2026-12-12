// examples/ajax_bar_demo/main.qml
// NovaAjaxBar · Usage 2 节「逐节真交互」标杆页（T131 加载与异步进度反馈类手写，非生成物）。
// qmllint disable unqualified missing-property
import QtQuick
import Nova.Controls
import "../_kit"

Item {
    id: demoRoot
    property var pal: null
    readonly property string componentName: "NovaAjaxBar"
    readonly property var sections: ["Basic", "Ajax filter"]
    property var cards: []
    Component.onCompleted: demoRoot.cards = [c1, c2]

    QtObject {
        id: st
        property int c1: 0
        property int c2: 0
        property int hits: 0
    }

    function s1() { st.c1=(st.c1+1)%3; cp1.started() }
    function s2() { st.c2=(st.c2+1)%3; cp2.increment(0.1); cp2.stop() }

    function snapshot(idx) {
        switch (idx) {
        case 1: return "1:" + "h=" + st.hits
        case 2: return "2:" + cp2.ajaxFilter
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
                status: "1:" + "h=" + st.hits
                note: "NovaAjaxBar · Basic → 信号接线 + 属性位切换读回（T131 加载与异步进度反馈类逐节真交互标杆，组件属性位真实切换读回 + on<Signal> 状态位等效驱动；native-usage / Quasar upstream 两类事实源并列留档，Qt 无 1:1 对等，如实标注不虚报全链路 v-model 复刻）。"
                Column { width: parent.width; spacing: 8
                    NovaAjaxBar {
                        id: cp1
                        width: 260; height: 36
                        progress: [0.2, 0.6, 0.9][st.c1]
                        onStarted: function() { st.hits++ }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s1() }
                        NovaChip { text: "c1=" + st.c1; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c2; pal: demoRoot.pal
                title: "02 · Ajax filter"
                status: "2:" + cp2.ajaxFilter
                note: "NovaAjaxBar · Ajax filter → 方法驱动 + 属性位切换读回（T131 加载与异步进度反馈类逐节真交互标杆，组件属性位真实切换读回 + on<Signal> 状态位等效驱动；native-usage / Quasar upstream 两类事实源并列留档，Qt 无 1:1 对等，如实标注不虚报全链路 v-model 复刻）。"
                Column { width: parent.width; spacing: 8
                    NovaAjaxBar {
                        id: cp2
                        width: 260; height: 36
                        ajaxFilter: [false, true, false][st.c2]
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
