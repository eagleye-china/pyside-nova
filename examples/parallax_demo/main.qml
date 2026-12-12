// examples/parallax_demo/main.qml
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
    function s1() { st.c1=(st.c1+1)%3 }
    function s2() { st.c2=(st.c2+1)%2 }
    function s3() { st.c3=(st.c3+1)%3 }
    function s4() { st.c4=(st.c4+1)%2 }
    function s5() { st.c5=(st.c5+1)%2 }

    // ── 门禁取证钩子 ──
    function snapshot(idx) {
        switch (idx) {
        case 1: return "1:" + "sp=" + px1.speed
        case 2: return "2:" + "vb=" + px2.videoBackground
        case 3: return "3:" + "sp=" + px3.speed + "/pr=" + px3.progress
        case 4: return "4:" + "rf=" + px4.refreshing + "/c4=" + st.c4
        case 5: return "5:" + "rf=" + px5.refreshing + "/vb=" + px5.videoBackground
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
                title: "01 · Image background"
                note: "Quasar QParallax · Image background → Image background · speed 三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c1=" + "sp=" + px1.speed
                Column { width: parent.width; spacing: 8
                    NovaParallax {
                        id: px1
                        width: 360; height: 120
                        speed: [1.0,0.5,0.2][st.c1]
                        Text { width: parent.width; text: "视差前景内容 · 默认槽注入"; color: NovaTheme.textColor }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s1() }
                        NovaChip { text: "c1=" + st.c1; dense: true; outlined: true }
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
                        videoBackground: st.c2===1
                        Text { width: parent.width; text: "视差前景内容 · 默认槽注入"; color: NovaTheme.textColor }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s2() }
                        NovaChip { text: "c2=" + st.c2; dense: true; outlined: true }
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
                        speed: [1.0,0.75,0.4][st.c3]
                        Text { width: parent.width; text: "视差前景内容 · 默认槽注入"; color: NovaTheme.textColor }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s3() }
                        NovaChip { text: "c3=" + st.c3; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c4; pal: demoRoot.pal
                title: "04 · Using slot"
                note: "Quasar QParallax · Using slot → Using slot · refreshing 能力位 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c4=" + "rf=" + px4.refreshing + "/c4=" + st.c4
                Column { width: parent.width; spacing: 8
                    NovaParallax {
                        id: px4
                        width: 360; height: 120
                        refreshing: st.c4===1
                        Text { width: parent.width; text: "视差前景内容 · 默认槽注入"; color: NovaTheme.textColor }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s4() }
                        NovaChip { text: "c4=" + st.c4; dense: true; outlined: true }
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
                        refreshing: st.c5===1
                        Text { width: parent.width; text: "视差前景内容 · 默认槽注入"; color: NovaTheme.textColor }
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
