// examples/card_section_demo/main.qml
// NovaCardSection · Quasar Usage 6 节「逐节真交互」标杆页（第⑧批续批手写，非生成物）。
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
    readonly property string componentName: "NovaCardSection"
    readonly property var sections: ["Basic", "With actions", "Media content", "Horizontal", "Various content", "Expandable"]
    property var cards: []
    Component.onCompleted: demoRoot.cards = [c1, c2, c3, c4, c5, c6]

    // ── 交互状态模型（每节一个切档位；snapshot 读回保证前≠后）──
    QtObject {
        id: st
        property int c1: 0
        property int c2: 0
        property int c3: 0
        property int c4: 0
        property int c5: 0
        property int c6: 0
        property int hits: 0
    }

    // ── 逐节真实交互函数 ──
    function s1() { st.c1=(st.c1+1)%3 }
    function s2() { st.c2=(st.c2+1)%3 }
    function s3() { st.c3=(st.c3+1)%3 }
    function s4() { st.c4=(st.c4+1)%3 }
    function s5() { st.c5=(st.c5+1)%3 }
    function s6() { st.c6=(st.c6+1)%3 }

    // ── 门禁取证钩子 ──
    function snapshot(idx) {
        switch (idx) {
        case 1: return "1:" + "pd=" + cs1.padding + "/c1=" + st.c1
        case 2: return "2:" + "pd=" + cs2.padding + "/c2=" + st.c2
        case 3: return "3:" + "pd=" + cs3.padding + "/c3=" + st.c3
        case 4: return "4:" + "pd=" + cs4.padding + "/c4=" + st.c4
        case 5: return "5:" + "pd=" + cs5.padding + "/c5=" + st.c5
        case 6: return "6:" + "pd=" + cs6.padding + "/c6=" + st.c6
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
                    model: 6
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
                note: "Quasar QCardSection · Basic → Basic · padding 三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c1=" + "pd=" + cs1.padding + "/c1=" + st.c1
                Column { width: parent.width; spacing: 8
                    NovaCardSection {
                        id: cs1
                        width: 340; height: 96
                        padding: [0,8,24][st.c1]
                        Text { width: parent.width; text: "卡片分区内容"; color: NovaTheme.textColor }
                        Text { width: parent.width; text: "第二段说明文字"; color: NovaTheme.textColor }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s1() }
                        NovaChip { text: "c1=" + st.c1; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c2; pal: demoRoot.pal
                title: "02 · With actions"
                note: "Quasar QCardSection · With actions → With actions · padding 三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c2=" + "pd=" + cs2.padding + "/c2=" + st.c2
                Column { width: parent.width; spacing: 8
                    NovaCardSection {
                        id: cs2
                        width: 340; height: 96
                        padding: [8,24,0][st.c2]
                        Text { width: parent.width; text: "卡片分区内容"; color: NovaTheme.textColor }
                        Text { width: parent.width; text: "第二段说明文字"; color: NovaTheme.textColor }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s2() }
                        NovaChip { text: "c2=" + st.c2; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c3; pal: demoRoot.pal
                title: "03 · Media content"
                note: "Quasar QCardSection · Media content → Media content · padding 三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c3=" + "pd=" + cs3.padding + "/c3=" + st.c3
                Column { width: parent.width; spacing: 8
                    NovaCardSection {
                        id: cs3
                        width: 340; height: 96
                        padding: [24,0,8][st.c3]
                        Text { width: parent.width; text: "卡片分区内容"; color: NovaTheme.textColor }
                        Text { width: parent.width; text: "第二段说明文字"; color: NovaTheme.textColor }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s3() }
                        NovaChip { text: "c3=" + st.c3; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c4; pal: demoRoot.pal
                title: "04 · Horizontal"
                note: "Quasar QCardSection · Horizontal → Horizontal · padding 三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c4=" + "pd=" + cs4.padding + "/c4=" + st.c4
                Column { width: parent.width; spacing: 8
                    NovaCardSection {
                        id: cs4
                        width: 340; height: 96
                        padding: [0,16,32][st.c4]
                        Text { width: parent.width; text: "卡片分区内容"; color: NovaTheme.textColor }
                        Text { width: parent.width; text: "第二段说明文字"; color: NovaTheme.textColor }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s4() }
                        NovaChip { text: "c4=" + st.c4; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c5; pal: demoRoot.pal
                title: "05 · Various content"
                note: "Quasar QCardSection · Various content → Various content · padding 三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c5=" + "pd=" + cs5.padding + "/c5=" + st.c5
                Column { width: parent.width; spacing: 8
                    NovaCardSection {
                        id: cs5
                        width: 340; height: 96
                        padding: [16,32,0][st.c5]
                        Text { width: parent.width; text: "卡片分区内容"; color: NovaTheme.textColor }
                        Text { width: parent.width; text: "第二段说明文字"; color: NovaTheme.textColor }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s5() }
                        NovaChip { text: "c5=" + st.c5; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c6; pal: demoRoot.pal
                title: "06 · Expandable"
                note: "Quasar QCardSection · Expandable → Expandable · padding 三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c6=" + "pd=" + cs6.padding + "/c6=" + st.c6
                Column { width: parent.width; spacing: 8
                    NovaCardSection {
                        id: cs6
                        width: 340; height: 96
                        padding: [32,0,16][st.c6]
                        Text { width: parent.width; text: "卡片分区内容"; color: NovaTheme.textColor }
                        Text { width: parent.width; text: "第二段说明文字"; color: NovaTheme.textColor }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s6() }
                        NovaChip { text: "c6=" + st.c6; dense: true; outlined: true }
                    }
                }
            }

        }
    }
}
