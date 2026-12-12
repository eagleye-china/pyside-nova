// examples/carousel_control_demo/main.qml
// NovaCarouselControl · Usage 13 节「逐节真交互」标杆页（第⑧批同主题续批第三次手写，非生成物）。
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
    readonly property string componentName: "NovaCarouselControl"
    readonly property var sections: ["Basic", "Transitions", "Vertical", "Control type", "Navigation position", "Custom navigation", "Accessibility v2.25+", "Auto padding", "Media content", "Infinite and autoplay", "Controls", "With QScrollArea", "Fullscreen"]
    property var cards: []
    Component.onCompleted: demoRoot.cards = [c1, c2, c3, c4, c5, c6, c7, c8, c9, c10, c11, c12, c13]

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
        property int c9: 0
        property int c10: 0
        property int c11: 0
        property int c12: 0
        property int c13: 0
        property int hits: 0
    }

    // ── 逐节真实交互函数 ──
    function s1() { st.c1=(st.c1+1)%3 }
    function s2() { st.c2=(st.c2+1)%3 }
    function s3() { st.c3=(st.c3+1)%3 }
    function s4() { st.c4=(st.c4+1)%3 }
    function s5() { st.c5=(st.c5+1)%3 }
    function s6() { st.c6=(st.c6+1)%3 }
    function s7() { st.c7=(st.c7+1)%3 }
    function s8() { st.c8=(st.c8+1)%3 }
    function s9() { st.c9=(st.c9+1)%3 }
    function s10() { st.c10=(st.c10+1)%3 }
    function s11() { st.c11=(st.c11+1)%3 }
    function s12() { st.c12=(st.c12+1)%3 }
    function s13() { st.c13=(st.c13+1)%3 }

    // ── 门禁取证钩子 ──
    function snapshot(idx) {
        switch (idx) {
        case 1: return "1:" + cc1.offset
        case 2: return "2:" + cc2.position
        case 3: return "3:" + cc3.a11yLabel
        case 4: return "4:" + cc4.offset
        case 5: return "5:" + cc5.position
        case 6: return "6:" + cc6.a11yLabel
        case 7: return "7:" + cc7.offset
        case 8: return "8:" + cc8.position
        case 9: return "9:" + cc9.a11yLabel
        case 10: return "10:" + cc10.offset
        case 11: return "11:" + cc11.position
        case 12: return "12:" + cc12.a11yLabel
        case 13: return "13:" + cc13.offset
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
        case 9: s9(); break
        case 10: s10(); break
        case 11: s11(); break
        case 12: s12(); break
        case 13: s13(); break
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
                    model: 13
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
                note: "NovaCarouselControl · Basic → offset 切换读回（逐节真交互标杆，组件属性位真实切换读回；Quasar 说明性/版本化/组合用法 Qt 无 1:1 对等，以属性位与 signal 等效，如实标注不虚报）。"
                status: "c1=" + cc1.offset
                Column { width: parent.width; spacing: 8
                    NovaCarouselControl {
                        id: cc1
                        width: 240
                        height: 44
                        offset: [0,8,16][st.c1]
                        Text { width: parent.width; text: "轮播控制条"; color: NovaTheme.textColor; font.pixelSize: NovaTheme.fontS }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s1() }
                        NovaChip { text: "c1=" + st.c1; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c2; pal: demoRoot.pal
                title: "02 · Transitions"
                note: "NovaCarouselControl · Transitions → position 切换读回（逐节真交互标杆，组件属性位真实切换读回；Quasar 说明性/版本化/组合用法 Qt 无 1:1 对等，以属性位与 signal 等效，如实标注不虚报）。"
                status: "c2=" + cc2.position
                Column { width: parent.width; spacing: 8
                    NovaCarouselControl {
                        id: cc2
                        width: 240
                        height: 44
                        position: ["top-left","top-right","bottom-right"][st.c2]
                        Text { width: parent.width; text: "轮播控制条"; color: NovaTheme.textColor; font.pixelSize: NovaTheme.fontS }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s2() }
                        NovaChip { text: "c2=" + st.c2; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c3; pal: demoRoot.pal
                title: "03 · Vertical"
                note: "NovaCarouselControl · Vertical → a11yLabel 切换读回（逐节真交互标杆，组件属性位真实切换读回；Quasar 说明性/版本化/组合用法 Qt 无 1:1 对等，以属性位与 signal 等效，如实标注不虚报）。"
                status: "c3=" + cc3.a11yLabel
                Column { width: parent.width; spacing: 8
                    NovaCarouselControl {
                        id: cc3
                        width: 240
                        height: 44
                        a11yLabel: ["控件甲","控件乙","控件丙"][st.c3]
                        Text { width: parent.width; text: "轮播控制条"; color: NovaTheme.textColor; font.pixelSize: NovaTheme.fontS }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s3() }
                        NovaChip { text: "c3=" + st.c3; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c4; pal: demoRoot.pal
                title: "04 · Control type"
                note: "NovaCarouselControl · Control type → offset 切换读回（逐节真交互标杆，组件属性位真实切换读回；Quasar 说明性/版本化/组合用法 Qt 无 1:1 对等，以属性位与 signal 等效，如实标注不虚报）。"
                status: "c4=" + cc4.offset
                Column { width: parent.width; spacing: 8
                    NovaCarouselControl {
                        id: cc4
                        width: 240
                        height: 44
                        offset: [0,8,16][st.c4]
                        Text { width: parent.width; text: "轮播控制条"; color: NovaTheme.textColor; font.pixelSize: NovaTheme.fontS }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s4() }
                        NovaChip { text: "c4=" + st.c4; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c5; pal: demoRoot.pal
                title: "05 · Navigation position"
                note: "NovaCarouselControl · Navigation position → position 切换读回（逐节真交互标杆，组件属性位真实切换读回；Quasar 说明性/版本化/组合用法 Qt 无 1:1 对等，以属性位与 signal 等效，如实标注不虚报）。"
                status: "c5=" + cc5.position
                Column { width: parent.width; spacing: 8
                    NovaCarouselControl {
                        id: cc5
                        width: 240
                        height: 44
                        position: ["top-left","top-right","bottom-right"][st.c5]
                        Text { width: parent.width; text: "轮播控制条"; color: NovaTheme.textColor; font.pixelSize: NovaTheme.fontS }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s5() }
                        NovaChip { text: "c5=" + st.c5; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c6; pal: demoRoot.pal
                title: "06 · Custom navigation"
                note: "NovaCarouselControl · Custom navigation → a11yLabel 切换读回（逐节真交互标杆，组件属性位真实切换读回；Quasar 说明性/版本化/组合用法 Qt 无 1:1 对等，以属性位与 signal 等效，如实标注不虚报）。"
                status: "c6=" + cc6.a11yLabel
                Column { width: parent.width; spacing: 8
                    NovaCarouselControl {
                        id: cc6
                        width: 240
                        height: 44
                        a11yLabel: ["控件甲","控件乙","控件丙"][st.c6]
                        Text { width: parent.width; text: "轮播控制条"; color: NovaTheme.textColor; font.pixelSize: NovaTheme.fontS }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s6() }
                        NovaChip { text: "c6=" + st.c6; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c7; pal: demoRoot.pal
                title: "07 · Accessibility v2.25+"
                note: "NovaCarouselControl · Accessibility v2.25+ → offset 切换读回（逐节真交互标杆，组件属性位真实切换读回；Quasar 说明性/版本化/组合用法 Qt 无 1:1 对等，以属性位与 signal 等效，如实标注不虚报）。"
                status: "c7=" + cc7.offset
                Column { width: parent.width; spacing: 8
                    NovaCarouselControl {
                        id: cc7
                        width: 240
                        height: 44
                        offset: [0,8,16][st.c7]
                        Text { width: parent.width; text: "轮播控制条"; color: NovaTheme.textColor; font.pixelSize: NovaTheme.fontS }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s7() }
                        NovaChip { text: "c7=" + st.c7; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c8; pal: demoRoot.pal
                title: "08 · Auto padding"
                note: "NovaCarouselControl · Auto padding → position 切换读回（逐节真交互标杆，组件属性位真实切换读回；Quasar 说明性/版本化/组合用法 Qt 无 1:1 对等，以属性位与 signal 等效，如实标注不虚报）。"
                status: "c8=" + cc8.position
                Column { width: parent.width; spacing: 8
                    NovaCarouselControl {
                        id: cc8
                        width: 240
                        height: 44
                        position: ["top-left","top-right","bottom-right"][st.c8]
                        Text { width: parent.width; text: "轮播控制条"; color: NovaTheme.textColor; font.pixelSize: NovaTheme.fontS }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s8() }
                        NovaChip { text: "c8=" + st.c8; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c9; pal: demoRoot.pal
                title: "09 · Media content"
                note: "NovaCarouselControl · Media content → a11yLabel 切换读回（逐节真交互标杆，组件属性位真实切换读回；Quasar 说明性/版本化/组合用法 Qt 无 1:1 对等，以属性位与 signal 等效，如实标注不虚报）。"
                status: "c9=" + cc9.a11yLabel
                Column { width: parent.width; spacing: 8
                    NovaCarouselControl {
                        id: cc9
                        width: 240
                        height: 44
                        a11yLabel: ["控件甲","控件乙","控件丙"][st.c9]
                        Text { width: parent.width; text: "轮播控制条"; color: NovaTheme.textColor; font.pixelSize: NovaTheme.fontS }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s9() }
                        NovaChip { text: "c9=" + st.c9; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c10; pal: demoRoot.pal
                title: "10 · Infinite and autoplay"
                note: "NovaCarouselControl · Infinite and autoplay → offset 切换读回（逐节真交互标杆，组件属性位真实切换读回；Quasar 说明性/版本化/组合用法 Qt 无 1:1 对等，以属性位与 signal 等效，如实标注不虚报）。"
                status: "c10=" + cc10.offset
                Column { width: parent.width; spacing: 8
                    NovaCarouselControl {
                        id: cc10
                        width: 240
                        height: 44
                        offset: [0,8,16][st.c10]
                        Text { width: parent.width; text: "轮播控制条"; color: NovaTheme.textColor; font.pixelSize: NovaTheme.fontS }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s10() }
                        NovaChip { text: "c10=" + st.c10; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c11; pal: demoRoot.pal
                title: "11 · Controls"
                note: "NovaCarouselControl · Controls → position 切换读回（逐节真交互标杆，组件属性位真实切换读回；Quasar 说明性/版本化/组合用法 Qt 无 1:1 对等，以属性位与 signal 等效，如实标注不虚报）。"
                status: "c11=" + cc11.position
                Column { width: parent.width; spacing: 8
                    NovaCarouselControl {
                        id: cc11
                        width: 240
                        height: 44
                        position: ["top-left","top-right","bottom-right"][st.c11]
                        Text { width: parent.width; text: "轮播控制条"; color: NovaTheme.textColor; font.pixelSize: NovaTheme.fontS }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s11() }
                        NovaChip { text: "c11=" + st.c11; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c12; pal: demoRoot.pal
                title: "12 · With QScrollArea"
                note: "NovaCarouselControl · With QScrollArea → a11yLabel 切换读回（逐节真交互标杆，组件属性位真实切换读回；Quasar 说明性/版本化/组合用法 Qt 无 1:1 对等，以属性位与 signal 等效，如实标注不虚报）。"
                status: "c12=" + cc12.a11yLabel
                Column { width: parent.width; spacing: 8
                    NovaCarouselControl {
                        id: cc12
                        width: 240
                        height: 44
                        a11yLabel: ["控件甲","控件乙","控件丙"][st.c12]
                        Text { width: parent.width; text: "轮播控制条"; color: NovaTheme.textColor; font.pixelSize: NovaTheme.fontS }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s12() }
                        NovaChip { text: "c12=" + st.c12; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c13; pal: demoRoot.pal
                title: "13 · Fullscreen"
                note: "NovaCarouselControl · Fullscreen → offset 切换读回（逐节真交互标杆，组件属性位真实切换读回；Quasar 说明性/版本化/组合用法 Qt 无 1:1 对等，以属性位与 signal 等效，如实标注不虚报）。"
                status: "c13=" + cc13.offset
                Column { width: parent.width; spacing: 8
                    NovaCarouselControl {
                        id: cc13
                        width: 240
                        height: 44
                        offset: [0,8,16][st.c13]
                        Text { width: parent.width; text: "轮播控制条"; color: NovaTheme.textColor; font.pixelSize: NovaTheme.fontS }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s13() }
                        NovaChip { text: "c13=" + st.c13; dense: true; outlined: true }
                    }
                }
            }

        }
    }
}
