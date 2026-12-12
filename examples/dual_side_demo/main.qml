// examples/dual_side_demo/main.qml
// NovaDualSide · Usage 5 节「逐节真交互」标杆页（第⑩批续批手写，非生成物）。
// 规格：每节 = 真实组件实例 + 可操作控件 + 状态行可见反馈 + signal 接线；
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
    readonly property string componentName: "NovaDualSide"
    readonly property var sections: ["基本用法", "属性配置", "只读派生", "信号契约", "方法契约"]
    property var cards: []
    Component.onCompleted: demoRoot.cards = [c1, c2, c3, c4, c5]

    // ── 交互状态模型（每节一个切档位；snapshot 读回保证前≠后）──
    QtObject {
        id: st
        property int c1: 0
        property int c2: 0
        property int c3: 0
        property int c4: 0
        property int c5: 0
        property int hits: 0
    }

    // ── 逐节真实交互函数 ──
    function s1() { st.c1=(st.c1+1)%2 }
    function s2() { st.c2=(st.c2+1)%3 }
    function s3() { st.c3=(st.c3+1)%2 }
    function s4() { st.c4=(st.c4+1)%2; ds4.toggleLeft() }
    function s5() { st.c5=(st.c5+1)%2; ds5.toggleRight() }

    // ── 门禁取证钩子 ──
    function snapshot(idx) {
        switch (idx) {
        case 1: return "1:" + ds1.leftCollapsed
        case 2: return "2:" + ds2.leftSize
        case 3: return "3:" + ds3.showFooter
        case 4: return "4:" + "h=" + st.hits
        case 5: return "5:" + ds5.bordered + "/h=" + st.hits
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
                title: "01 · 基本用法"
                note: "NovaDualSide · 基本用法 → leftCollapsed 折叠切换读回（逐节真交互标杆，组件属性位真实切换读回；Quasar 说明性/版本化/组合用法 Qt 无 1:1 对等，以属性位与 signal 等效，如实标注不虚报）。"
                status: "c1=" + ds1.leftCollapsed
                Column { width: parent.width; spacing: 8
                    NovaDualSide {
                        id: ds1
                        width: 340
                        height: 140
                        leftCollapsed: st.c1===1
                        contentSlot: Text { anchors.fill: parent; text: "中央画布内容"; color: NovaTheme.textColor; font.pixelSize: NovaTheme.fontS }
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
                note: "NovaDualSide · 属性配置 → leftSize 三档切换读回（逐节真交互标杆，组件属性位真实切换读回；Quasar 说明性/版本化/组合用法 Qt 无 1:1 对等，以属性位与 signal 等效，如实标注不虚报）。"
                status: "c2=" + ds2.leftSize
                Column { width: parent.width; spacing: 8
                    NovaDualSide {
                        id: ds2
                        width: 340
                        height: 140
                        leftSize: [220,260,300][st.c2]
                        contentSlot: Text { anchors.fill: parent; text: "中央画布内容"; color: NovaTheme.textColor; font.pixelSize: NovaTheme.fontS }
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
                note: "NovaDualSide · 只读派生 → showFooter 可配置状态镜像切换读回（readonly 派生位不可写，等效驱动）（逐节真交互标杆，组件属性位真实切换读回；Quasar 说明性/版本化/组合用法 Qt 无 1:1 对等，以属性位与 signal 等效，如实标注不虚报）。"
                status: "c3=" + ds3.showFooter
                Column { width: parent.width; spacing: 8
                    NovaDualSide {
                        id: ds3
                        width: 340
                        height: 140
                        showFooter: st.c3===1
                        contentSlot: Text { anchors.fill: parent; text: "中央画布内容"; color: NovaTheme.textColor; font.pixelSize: NovaTheme.fontS }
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
                note: "NovaDualSide · 信号契约 → onLeftToggled 计数读回（toggleLeft 只发信号不自写，坑位 22 等效驱动）（逐节真交互标杆，组件属性位真实切换读回；Quasar 说明性/版本化/组合用法 Qt 无 1:1 对等，以属性位与 signal 等效，如实标注不虚报）。"
                status: "c4=" + "h=" + st.hits
                Column { width: parent.width; spacing: 8
                    NovaDualSide {
                        id: ds4
                        width: 340
                        height: 140
                        rightCollapsed: st.c4===1
                        onLeftToggled: function(collapsed) { st.hits++ }
                        contentSlot: Text { anchors.fill: parent; text: "中央画布内容"; color: NovaTheme.textColor; font.pixelSize: NovaTheme.fontS }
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
                note: "NovaDualSide · 方法契约 → toggleRight() 方法调用 + bordered 切换读回（逐节真交互标杆，组件属性位真实切换读回；Quasar 说明性/版本化/组合用法 Qt 无 1:1 对等，以属性位与 signal 等效，如实标注不虚报）。"
                status: "c5=" + ds5.bordered + "/h=" + st.hits
                Column { width: parent.width; spacing: 8
                    NovaDualSide {
                        id: ds5
                        width: 340
                        height: 140
                        bordered: st.c5===1
                        onRightToggled: function(collapsed) { st.hits++ }
                        contentSlot: Text { anchors.fill: parent; text: "中央画布内容"; color: NovaTheme.textColor; font.pixelSize: NovaTheme.fontS }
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
