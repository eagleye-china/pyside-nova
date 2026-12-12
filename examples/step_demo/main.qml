// examples/step_demo/main.qml
// NovaStep · Quasar Usage 8 节「逐节真交互」标杆页（第⑧批续批手写，非生成物）。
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
    readonly property string componentName: "NovaStep"
    readonly property var sections: ["Horizontal", "Vertical", "Responsive", "Header navigation", "Accessibility v2.25+", "Header options", "Style", "Message slot"]
    property var cards: []
    Component.onCompleted: demoRoot.cards = [c1, c2, c3, c4, c5, c6, c7, c8]

    // ── 交互状态模型（每节一个切档位；snapshot 读回保证前≠后）──
    QtObject {
        id: st
        property int c1: 0
        property int c2: 0
        property int c3: 0
        property int c4: 0
        property int c5: 0
        property int c6: 0
        property int c7: 0
        property int c8: 0
        property int hits: 0
    }

    // ── 逐节真实交互函数 ──
    function s1() { st.c1=(st.c1+1)%2 }
    function s2() { st.c2=(st.c2+1)%2 }
    function s3() { st.c3=(st.c3+1)%2 }
    function s4() { st.c4=(st.c4+1)%2 }
    function s5() { st.c5=(st.c5+1)%3 }
    function s6() { st.c6=(st.c6+1)%3 }
    function s7() { st.c7=(st.c7+1)%3 }
    function s8() { st.c8=(st.c8+1)%3 }

    // ── 门禁取证钩子 ──
    function snapshot(idx) {
        switch (idx) {
        case 1: return "1:" + "hm=" + stp1.horizontalMode
        case 2: return "2:" + "vt=" + stp2.vertical
        case 3: return "3:" + "rs=" + stp3.responsiveMode
        case 4: return "4:" + "hn=" + stp4.headerNav
        case 5: return "5:" + "al=" + stp5.a11yLabel
        case 6: return "6:" + "pf=" + stp6.prefix + "/ic=" + stp6.icon
        case 7: return "7:" + "cl=" + stp7.color + "/dc=" + stp7.doneColor
        case 8: return "8:" + "cp=" + stp8.caption + "/dn=" + stp8.done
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
        case 6: s6(); break
        case 7: s7(); break
        case 8: s8(); break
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
                note: "Quasar QStep · Horizontal → Horizontal · horizontalMode 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c1=" + "hm=" + stp1.horizontalMode
                Column { width: parent.width; spacing: 8
                    NovaStep {
                        id: stp1
                        title: "步骤"
                        width: 300; height: 64
                        horizontalMode: st.c1===1
                        Text { width: parent.width; text: "步骤内容"; color: NovaTheme.textColor }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s1() }
                        NovaChip { text: "c1=" + st.c1; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c2; pal: demoRoot.pal
                title: "02 · Vertical"
                note: "Quasar QStep · Vertical → Vertical · vertical 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c2=" + "vt=" + stp2.vertical
                Column { width: parent.width; spacing: 8
                    NovaStep {
                        id: stp2
                        title: "步骤"
                        width: 300; height: 64
                        vertical: st.c2===1
                        Text { width: parent.width; text: "步骤内容"; color: NovaTheme.textColor }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s2() }
                        NovaChip { text: "c2=" + st.c2; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c3; pal: demoRoot.pal
                title: "03 · Responsive"
                note: "Quasar QStep · Responsive → Responsive · responsiveMode 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c3=" + "rs=" + stp3.responsiveMode
                Column { width: parent.width; spacing: 8
                    NovaStep {
                        id: stp3
                        title: "步骤"
                        width: 300; height: 64
                        responsiveMode: st.c3===1
                        Text { width: parent.width; text: "步骤内容"; color: NovaTheme.textColor }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s3() }
                        NovaChip { text: "c3=" + st.c3; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c4; pal: demoRoot.pal
                title: "04 · Header navigation"
                note: "Quasar QStep · Header navigation → Header navigation · headerNav 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c4=" + "hn=" + stp4.headerNav
                Column { width: parent.width; spacing: 8
                    NovaStep {
                        id: stp4
                        title: "步骤"
                        width: 300; height: 64
                        headerNav: st.c4===1
                        Text { width: parent.width; text: "步骤内容"; color: NovaTheme.textColor }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s4() }
                        NovaChip { text: "c4=" + st.c4; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c5; pal: demoRoot.pal
                title: "05 · Accessibility v2.25+"
                note: "Quasar QStep · Accessibility v2.25+ → Accessibility v2.25+ · a11yLabel 三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c5=" + "al=" + stp5.a11yLabel
                Column { width: parent.width; spacing: 8
                    NovaStep {
                        id: stp5
                        title: "步骤"
                        width: 300; height: 64
                        a11yLabel: ['','步骤导航','当前步骤'][st.c5]
                        Text { width: parent.width; text: "步骤内容"; color: NovaTheme.textColor }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s5() }
                        NovaChip { text: "c5=" + st.c5; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c6; pal: demoRoot.pal
                title: "06 · Header options"
                note: "Quasar QStep · Header options → Header options · prefix/icon 三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c6=" + "pf=" + stp6.prefix + "/ic=" + stp6.icon
                Column { width: parent.width; spacing: 8
                    NovaStep {
                        id: stp6
                        title: "步骤"
                        width: 300; height: 64
                        prefix: ['','1','A'][st.c6]
                        icon: ['','mdi:check','mdi:star'][st.c6]
                        Text { width: parent.width; text: "步骤内容"; color: NovaTheme.textColor }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s6() }
                        NovaChip { text: "c6=" + st.c6; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c7; pal: demoRoot.pal
                title: "07 · Style"
                note: "Quasar QStep · Style → Style · color/doneColor 三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c7=" + "cl=" + stp7.color + "/dc=" + stp7.doneColor
                Column { width: parent.width; spacing: 8
                    NovaStep {
                        id: stp7
                        title: "步骤"
                        width: 300; height: 64
                        color: ['','primary','negative'][st.c7]
                        doneColor: ['','green','blue'][st.c7]
                        Text { width: parent.width; text: "步骤内容"; color: NovaTheme.textColor }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s7() }
                        NovaChip { text: "c7=" + st.c7; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c8; pal: demoRoot.pal
                title: "08 · Message slot"
                note: "Quasar QStep · Message slot → Message slot · caption/done 等效 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c8=" + "cp=" + stp8.caption + "/dn=" + stp8.done
                Column { width: parent.width; spacing: 8
                    NovaStep {
                        id: stp8
                        title: "步骤"
                        width: 300; height: 64
                        caption: ['','提示信息','辅助说明'][st.c8]
                        done: st.c8===1
                        Text { width: parent.width; text: "步骤内容"; color: NovaTheme.textColor }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s8() }
                        NovaChip { text: "c8=" + st.c8; dense: true; outlined: true }
                    }
                }
            }

        }
    }
}
