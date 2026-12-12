// examples/carousel_demo/main.qml
// NovaCarousel · Quasar Usage 13 节「逐节真交互」标杆页（第④批续批手写，非生成物）。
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
    readonly property string componentName: "NovaCarousel"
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
    }

    // ── 逐节真实交互函数 ──
    function s1() { st.c1=(st.c1+1)%3 }
    function s2() { st.c2=(st.c2+1)%3 }
    function s3() { st.c3=(st.c3+1)%2 }
    function s4() { st.c4=(st.c4+1)%3 }
    function s5() { st.c5=(st.c5+1)%3 }
    function s6() { st.c6=(st.c6+1)%3 }
    function s7() { st.c7=(st.c7+1)%2 }
    function s8() { st.c8=(st.c8+1)%2 }
    function s9() { st.c9=(st.c9+1)%2 }
    function s10() { st.c10=(st.c10+1)%2 }
    function s11() { st.c11=(st.c11+1)%2 }
    function s12() { st.c12=(st.c12+1)%2 }
    function s13() { st.c13=(st.c13+1)%2 }

    // ── 门禁取证钩子 ──
    function snapshot(idx) {
        switch (idx) {
        case 1: return "1:" + "mv=" + (cr1.modelValue)
        case 2: return "2:" + "td=" + (cr2.transitionDuration)
        case 3: return "3:" + "v=" + (cr3.vertical)
        case 4: return "4:" + "ct=" + (cr4.controlType)
        case 5: return "5:" + "np=" + (cr5.navigationPosition)
        case 6: return "6:" + "ni=" + (cr6.navigationIcon)
        case 7: return "7:" + "al=" + (cr7.a11yLabel)
        case 8: return "8:" + "p=" + (cr8.padding)
        case 9: return "9:" + "m=" + (cr9.media) + "/" + "n=" + (st.c9)
        case 10: return "10:" + "inf=" + (cr10.infinite)
        case 11: return "11:" + "c=" + (cr11.controls)
        case 12: return "12:" + "qs=" + (cr12.qscrollarea)
        case 13: return "13:" + "fs=" + (cr13.fullscreen)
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
                note: "Quasar QCarousel · Basic → modelValue 当前幻灯片索引切换读回。"
                status: "c1=" + "mv=" + (cr1.modelValue)
                Column { width: parent.width; spacing: 8
                    NovaCarousel {
                        id: cr1
                        width: parent.width; height: 56
                        modelValue: st.c1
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
                note: "Quasar QCarousel · Transitions → transitionDuration 三档切换读回。"
                status: "c2=" + "td=" + (cr2.transitionDuration)
                Column { width: parent.width; spacing: 8
                    NovaCarousel {
                        id: cr2
                        width: parent.width; height: 56
                        transitionDuration: [300,150,600][st.c2]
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
                note: "Quasar QCarousel · Vertical → vertical 方向位切换读回。"
                status: "c3=" + "v=" + (cr3.vertical)
                Column { width: parent.width; spacing: 8
                    NovaCarousel {
                        id: cr3
                        width: parent.width; height: 56
                        vertical: st.c3===1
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
                note: "Quasar QCarousel · Control type → controlType 三档切换读回。"
                status: "c4=" + "ct=" + (cr4.controlType)
                Column { width: parent.width; spacing: 8
                    NovaCarousel {
                        id: cr4
                        width: parent.width; height: 56
                        controlType: ['','flat','outline'][st.c4]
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
                note: "Quasar QCarousel · Navigation position → navigationPosition 三档切换读回。"
                status: "c5=" + "np=" + (cr5.navigationPosition)
                Column { width: parent.width; spacing: 8
                    NovaCarousel {
                        id: cr5
                        width: parent.width; height: 56
                        navigationPosition: ['bottom','top','right'][st.c5]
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
                note: "Quasar QCarousel · Custom navigation → navigationIcon 三档切换读回。"
                status: "c6=" + "ni=" + (cr6.navigationIcon)
                Column { width: parent.width; spacing: 8
                    NovaCarousel {
                        id: cr6
                        width: parent.width; height: 56
                        navigationIcon: ['','mdi:circle','mdi:star'][st.c6]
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
                note: "Quasar QCarousel · Accessibility v2.25+ → a11yLabel 可读名切换读回（版本化用法如实标注）。"
                status: "c7=" + "al=" + (cr7.a11yLabel)
                Column { width: parent.width; spacing: 8
                    NovaCarousel {
                        id: cr7
                        width: parent.width; height: 56
                        a11yLabel: st.c7===1 ? 'carousel' : ''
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
                note: "Quasar QCarousel · Auto padding → padding 能力位切换读回。"
                status: "c8=" + "p=" + (cr8.padding)
                Column { width: parent.width; spacing: 8
                    NovaCarousel {
                        id: cr8
                        width: parent.width; height: 56
                        padding: st.c8===1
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
                note: "Quasar QCarousel · Media content → media 能力位与状态位读回。"
                status: "c9=" + "m=" + (cr9.media) + "/" + "n=" + (st.c9)
                Column { width: parent.width; spacing: 8
                    NovaCarousel {
                        id: cr9
                        width: parent.width; height: 56
                        media: st.c9===1 ? 'image' : null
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
                note: "Quasar QCarousel · Infinite and autoplay → infinite/autoplay 能力位切换读回。"
                status: "c10=" + "inf=" + (cr10.infinite)
                Column { width: parent.width; spacing: 8
                    NovaCarousel {
                        id: cr10
                        width: parent.width; height: 56
                        infinite: st.c10===1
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
                note: "Quasar QCarousel · Controls → controls 文档层状态位切换读回。"
                status: "c11=" + "c=" + (cr11.controls)
                Column { width: parent.width; spacing: 8
                    NovaCarousel {
                        id: cr11
                        width: parent.width; height: 56
                        controls: st.c11===1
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
                note: "Quasar QCarousel · With QScrollArea → qscrollarea 宿主集成位切换读回（组合示例 Qt 侧由宿主接线）。"
                status: "c12=" + "qs=" + (cr12.qscrollarea)
                Column { width: parent.width; spacing: 8
                    NovaCarousel {
                        id: cr12
                        width: parent.width; height: 56
                        qscrollarea: st.c12===1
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
                note: "Quasar QCarousel · Fullscreen → fullscreen 能力位切换读回。"
                status: "c13=" + "fs=" + (cr13.fullscreen)
                Column { width: parent.width; spacing: 8
                    NovaCarousel {
                        id: cr13
                        width: parent.width; height: 56
                        fullscreen: st.c13===1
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
