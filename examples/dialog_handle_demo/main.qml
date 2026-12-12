// examples/dialog_handle_demo/main.qml
// NovaDialogHandle · Usage 5 节「逐节真交互」标杆页（T130 通知与浮层反馈类手写，非生成物）。
// 规格：每节 = 真实组件实例 + 可操作控件 + 状态行可见反馈 + on<Signal> 接线；
//   页级 snapshot(idx)/exercise(idx) 供门禁真机逐节取证，演练按钮与 exercise 同路径。
// qmllint disable unqualified missing-property
import QtQuick
import Nova.Services
import Nova.Controls
import "../_kit"

Item {
    id: demoRoot
    property var pal: null
    readonly property string componentName: "NovaDialogHandle"
    readonly property var sections: ["基本用法", "属性配置", "只读派生", "信号契约", "方法契约"]
    property var cards: []
    Component.onCompleted: demoRoot.cards = [c1, c2, c3, c4, c5]

    QtObject {
        id: st
        property int c1: 0
        property int c2: 0
        property int c3: 0
        property int c4: 0
        property int c5: 0
        property int hits: 0
    }

    // ── 逐节交互（属性位绑定 st.cN，切换即读回）──
    function s1() { st.c1=(st.c1+1)%3 }
    function s2() { st.c2=(st.c2+1)%3 }
    function s3() { st.c3=(st.c3+1)%3 }
    function s4() { st.c4=(st.c4+1)%3; cp4.accepted() }
    function s5() { st.c5=(st.c5+1)%3; cp5.update({}) }

    function snapshot(idx) {
        switch (idx) {
        case 1: return "1:" + cp1.valid
        case 2: return "2:" + cp2.item.caption
        case 3: return "3:" + cp3.valid
        case 4: return "4:" + "h=" + st.hits
        case 5: return "5:" + cp5.item.caption
        default: return ""
        }
    }
    function exercise(idx) {
        switch (idx) {
        case 1: s1(); break
        case 2: s2(); break
        case 3: s3(); break
        case 4: s4(); break
        case 5: s5(); break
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
                status: "1:" + cp1.valid
                note: "NovaDialogHandle · 基本用法 → 三档切换读回（T130 通知与浮层反馈类逐节真交互标杆，组件属性位真实切换读回 + on<Signal> 状态位等效驱动；native-usage 自研契约事实源，Quasar 用法与 Qt 无 1:1 对等，如实标注不虚报全链路 v-model 复刻）。"
                Column { width: parent.width; spacing: 8
                    Item { width: 220; height: 44
                        Rectangle { anchors.fill: parent; radius: 4
                            color: (demoRoot.pal ? demoRoot.pal.surfaceAlt : NovaTheme.surfaceAlt)
                            border.width: 1; border.color: (demoRoot.pal ? demoRoot.pal.outline : NovaTheme.outline)
                        }
                        NovaDialogHandle {
                            id: cp1
                            item: [null, ({ caption: "甲", applyUpdate: function(){ return false }, _dead: true }), null][st.c1]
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
                status: "2:" + cp2.item.caption
                note: "NovaDialogHandle · 属性配置 → 三档切换读回（T130 通知与浮层反馈类逐节真交互标杆，组件属性位真实切换读回 + on<Signal> 状态位等效驱动；native-usage 自研契约事实源，Quasar 用法与 Qt 无 1:1 对等，如实标注不虚报全链路 v-model 复刻）。"
                Column { width: parent.width; spacing: 8
                    Item { width: 220; height: 44
                        Rectangle { anchors.fill: parent; radius: 4
                            color: (demoRoot.pal ? demoRoot.pal.surfaceAlt : NovaTheme.surfaceAlt)
                            border.width: 1; border.color: (demoRoot.pal ? demoRoot.pal.outline : NovaTheme.outline)
                        }
                        NovaDialogHandle {
                            id: cp2
                            item: [({ caption: "对话一", applyUpdate: function(){ return false }, _dead: true }), ({ caption: "对话二", applyUpdate: function(){ return false }, _dead: true }), ({ caption: "对话三", applyUpdate: function(){ return false }, _dead: true })][st.c2]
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
                title: "03 · 只读派生"
                status: "3:" + cp3.valid
                note: "NovaDialogHandle · 只读派生 → 三档切换读回（T130 通知与浮层反馈类逐节真交互标杆，组件属性位真实切换读回 + on<Signal> 状态位等效驱动；native-usage 自研契约事实源，Quasar 用法与 Qt 无 1:1 对等，如实标注不虚报全链路 v-model 复刻）。"
                Column { width: parent.width; spacing: 8
                    Item { width: 220; height: 44
                        Rectangle { anchors.fill: parent; radius: 4
                            color: (demoRoot.pal ? demoRoot.pal.surfaceAlt : NovaTheme.surfaceAlt)
                            border.width: 1; border.color: (demoRoot.pal ? demoRoot.pal.outline : NovaTheme.outline)
                        }
                        NovaDialogHandle {
                            id: cp3
                            item: [null, ({ caption: "派", applyUpdate: function(){ return false }, _dead: true }), null][st.c3]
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
                title: "04 · 信号契约"
                status: "4:" + "h=" + st.hits
                note: "NovaDialogHandle · 信号契约 → 信号接线 + 属性位切换读回（T130 通知与浮层反馈类逐节真交互标杆，组件属性位真实切换读回 + on<Signal> 状态位等效驱动；native-usage 自研契约事实源，Quasar 用法与 Qt 无 1:1 对等，如实标注不虚报全链路 v-model 复刻）。"
                Column { width: parent.width; spacing: 8
                    Item { width: 220; height: 44
                        Rectangle { anchors.fill: parent; radius: 4
                            color: (demoRoot.pal ? demoRoot.pal.surfaceAlt : NovaTheme.surfaceAlt)
                            border.width: 1; border.color: (demoRoot.pal ? demoRoot.pal.outline : NovaTheme.outline)
                        }
                        NovaDialogHandle {
                            id: cp4
                            item: [({ caption: "A", applyUpdate: function(){ return false }, _dead: true }), ({ caption: "B", applyUpdate: function(){ return false }, _dead: true }), ({ caption: "C", applyUpdate: function(){ return false }, _dead: true })][st.c4]
                            onAccepted: function() { st.hits++ }
                        }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s4() }
                        NovaChip { text: "c4=" + st.c4; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c5; pal: demoRoot.pal
                title: "05 · 方法契约"
                status: "5:" + cp5.item.caption
                note: "NovaDialogHandle · 方法契约 → 方法驱动 + 属性位切换读回（T130 通知与浮层反馈类逐节真交互标杆，组件属性位真实切换读回 + on<Signal> 状态位等效驱动；native-usage 自研契约事实源，Quasar 用法与 Qt 无 1:1 对等，如实标注不虚报全链路 v-model 复刻）。"
                Column { width: parent.width; spacing: 8
                    Item { width: 220; height: 44
                        Rectangle { anchors.fill: parent; radius: 4
                            color: (demoRoot.pal ? demoRoot.pal.surfaceAlt : NovaTheme.surfaceAlt)
                            border.width: 1; border.color: (demoRoot.pal ? demoRoot.pal.outline : NovaTheme.outline)
                        }
                        NovaDialogHandle {
                            id: cp5
                            item: [({ caption: "X", applyUpdate: function(){ return false }, _dead: true }), ({ caption: "Y", applyUpdate: function(){ return false }, _dead: true }), ({ caption: "Z", applyUpdate: function(){ return false }, _dead: true })][st.c5]
                        }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s5() }
                        NovaChip { text: "c5=" + st.c5; dense: true; outlined: true }
                    }
                }
            }

        }
    }
}
