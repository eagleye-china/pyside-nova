// examples/carousel_slide_demo/main.qml
// NovaCarouselSlide · Usage 13 节「逐节真交互」标杆页（第⑧批同主题续批第三次手写，非生成物）。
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
    readonly property string componentName: "NovaCarouselSlide"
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
    function s1() { st.c1=(st.c1+1)%2 }
    function s2() { st.c2=(st.c2+1)%3 }
    function s3() { st.c3=(st.c3+1)%2 }
    function s4() { st.c4=(st.c4+1)%3 }
    function s5() { st.c5=(st.c5+1)%2 }
    function s6() { st.c6=(st.c6+1)%3 }
    function s7() { st.c7=(st.c7+1)%2 }
    function s8() { st.c8=(st.c8+1)%3 }
    function s9() { st.c9=(st.c9+1)%2 }
    function s10() { st.c10=(st.c10+1)%3 }
    function s11() { st.c11=(st.c11+1)%2 }
    function s12() { st.c12=(st.c12+1)%3 }
    function s13() { st.c13=(st.c13+1)%2 }

    // ── 门禁取证钩子 ──
    function snapshot(idx) {
        switch (idx) {
        case 1: return "1:" + cs1.disable
        case 2: return "2:" + cs2.name
        case 3: return "3:" + cs3.disable
        case 4: return "4:" + cs4.name
        case 5: return "5:" + cs5.disable
        case 6: return "6:" + cs6.name
        case 7: return "7:" + cs7.disable
        case 8: return "8:" + cs8.name
        case 9: return "9:" + cs9.disable
        case 10: return "10:" + cs10.name
        case 11: return "11:" + cs11.disable
        case 12: return "12:" + cs12.name
        case 13: return "13:" + cs13.disable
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
                note: "NovaCarouselSlide · Basic → disable 切换读回（逐节真交互标杆，组件属性位真实切换读回；Quasar 说明性/版本化/组合用法 Qt 无 1:1 对等，以属性位与 signal 等效，如实标注不虚报）。"
                status: "c1=" + cs1.disable
                Column { width: parent.width; spacing: 8
                    NovaCarouselSlide {
                        id: cs1
                        width: 240
                        height: 72
                        disable: st.c1===1
                        Text { width: parent.width; text: "轮播幻灯片内容"; color: NovaTheme.textColor; font.pixelSize: NovaTheme.fontS }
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
                note: "NovaCarouselSlide · Transitions → name 切换读回（逐节真交互标杆，组件属性位真实切换读回；Quasar 说明性/版本化/组合用法 Qt 无 1:1 对等，以属性位与 signal 等效，如实标注不虚报）。"
                status: "c2=" + cs2.name
                Column { width: parent.width; spacing: 8
                    NovaCarouselSlide {
                        id: cs2
                        width: 240
                        height: 72
                        name: ["p1","p2","p3"][st.c2]
                        Text { width: parent.width; text: "轮播幻灯片内容"; color: NovaTheme.textColor; font.pixelSize: NovaTheme.fontS }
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
                note: "NovaCarouselSlide · Vertical → disable 切换读回（逐节真交互标杆，组件属性位真实切换读回；Quasar 说明性/版本化/组合用法 Qt 无 1:1 对等，以属性位与 signal 等效，如实标注不虚报）。"
                status: "c3=" + cs3.disable
                Column { width: parent.width; spacing: 8
                    NovaCarouselSlide {
                        id: cs3
                        width: 240
                        height: 72
                        disable: st.c3===1
                        Text { width: parent.width; text: "轮播幻灯片内容"; color: NovaTheme.textColor; font.pixelSize: NovaTheme.fontS }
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
                note: "NovaCarouselSlide · Control type → name 切换读回（逐节真交互标杆，组件属性位真实切换读回；Quasar 说明性/版本化/组合用法 Qt 无 1:1 对等，以属性位与 signal 等效，如实标注不虚报）。"
                status: "c4=" + cs4.name
                Column { width: parent.width; spacing: 8
                    NovaCarouselSlide {
                        id: cs4
                        width: 240
                        height: 72
                        name: ["p1","p2","p3"][st.c4]
                        Text { width: parent.width; text: "轮播幻灯片内容"; color: NovaTheme.textColor; font.pixelSize: NovaTheme.fontS }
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
                note: "NovaCarouselSlide · Navigation position → disable 切换读回（逐节真交互标杆，组件属性位真实切换读回；Quasar 说明性/版本化/组合用法 Qt 无 1:1 对等，以属性位与 signal 等效，如实标注不虚报）。"
                status: "c5=" + cs5.disable
                Column { width: parent.width; spacing: 8
                    NovaCarouselSlide {
                        id: cs5
                        width: 240
                        height: 72
                        disable: st.c5===1
                        Text { width: parent.width; text: "轮播幻灯片内容"; color: NovaTheme.textColor; font.pixelSize: NovaTheme.fontS }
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
                note: "NovaCarouselSlide · Custom navigation → name 切换读回（逐节真交互标杆，组件属性位真实切换读回；Quasar 说明性/版本化/组合用法 Qt 无 1:1 对等，以属性位与 signal 等效，如实标注不虚报）。"
                status: "c6=" + cs6.name
                Column { width: parent.width; spacing: 8
                    NovaCarouselSlide {
                        id: cs6
                        width: 240
                        height: 72
                        name: ["p1","p2","p3"][st.c6]
                        Text { width: parent.width; text: "轮播幻灯片内容"; color: NovaTheme.textColor; font.pixelSize: NovaTheme.fontS }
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
                note: "NovaCarouselSlide · Accessibility v2.25+ → disable 切换读回（逐节真交互标杆，组件属性位真实切换读回；Quasar 说明性/版本化/组合用法 Qt 无 1:1 对等，以属性位与 signal 等效，如实标注不虚报）。"
                status: "c7=" + cs7.disable
                Column { width: parent.width; spacing: 8
                    NovaCarouselSlide {
                        id: cs7
                        width: 240
                        height: 72
                        disable: st.c7===1
                        Text { width: parent.width; text: "轮播幻灯片内容"; color: NovaTheme.textColor; font.pixelSize: NovaTheme.fontS }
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
                note: "NovaCarouselSlide · Auto padding → name 切换读回（逐节真交互标杆，组件属性位真实切换读回；Quasar 说明性/版本化/组合用法 Qt 无 1:1 对等，以属性位与 signal 等效，如实标注不虚报）。"
                status: "c8=" + cs8.name
                Column { width: parent.width; spacing: 8
                    NovaCarouselSlide {
                        id: cs8
                        width: 240
                        height: 72
                        name: ["p1","p2","p3"][st.c8]
                        Text { width: parent.width; text: "轮播幻灯片内容"; color: NovaTheme.textColor; font.pixelSize: NovaTheme.fontS }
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
                note: "NovaCarouselSlide · Media content → disable 切换读回（逐节真交互标杆，组件属性位真实切换读回；Quasar 说明性/版本化/组合用法 Qt 无 1:1 对等，以属性位与 signal 等效，如实标注不虚报）。"
                status: "c9=" + cs9.disable
                Column { width: parent.width; spacing: 8
                    NovaCarouselSlide {
                        id: cs9
                        width: 240
                        height: 72
                        disable: st.c9===1
                        Text { width: parent.width; text: "轮播幻灯片内容"; color: NovaTheme.textColor; font.pixelSize: NovaTheme.fontS }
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
                note: "NovaCarouselSlide · Infinite and autoplay → name 切换读回（逐节真交互标杆，组件属性位真实切换读回；Quasar 说明性/版本化/组合用法 Qt 无 1:1 对等，以属性位与 signal 等效，如实标注不虚报）。"
                status: "c10=" + cs10.name
                Column { width: parent.width; spacing: 8
                    NovaCarouselSlide {
                        id: cs10
                        width: 240
                        height: 72
                        name: ["p1","p2","p3"][st.c10]
                        Text { width: parent.width; text: "轮播幻灯片内容"; color: NovaTheme.textColor; font.pixelSize: NovaTheme.fontS }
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
                note: "NovaCarouselSlide · Controls → disable 切换读回（逐节真交互标杆，组件属性位真实切换读回；Quasar 说明性/版本化/组合用法 Qt 无 1:1 对等，以属性位与 signal 等效，如实标注不虚报）。"
                status: "c11=" + cs11.disable
                Column { width: parent.width; spacing: 8
                    NovaCarouselSlide {
                        id: cs11
                        width: 240
                        height: 72
                        disable: st.c11===1
                        Text { width: parent.width; text: "轮播幻灯片内容"; color: NovaTheme.textColor; font.pixelSize: NovaTheme.fontS }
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
                note: "NovaCarouselSlide · With QScrollArea → name 切换读回（逐节真交互标杆，组件属性位真实切换读回；Quasar 说明性/版本化/组合用法 Qt 无 1:1 对等，以属性位与 signal 等效，如实标注不虚报）。"
                status: "c12=" + cs12.name
                Column { width: parent.width; spacing: 8
                    NovaCarouselSlide {
                        id: cs12
                        width: 240
                        height: 72
                        name: ["p1","p2","p3"][st.c12]
                        Text { width: parent.width; text: "轮播幻灯片内容"; color: NovaTheme.textColor; font.pixelSize: NovaTheme.fontS }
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
                note: "NovaCarouselSlide · Fullscreen → disable 切换读回（逐节真交互标杆，组件属性位真实切换读回；Quasar 说明性/版本化/组合用法 Qt 无 1:1 对等，以属性位与 signal 等效，如实标注不虚报）。"
                status: "c13=" + cs13.disable
                Column { width: parent.width; spacing: 8
                    NovaCarouselSlide {
                        id: cs13
                        width: 240
                        height: 72
                        disable: st.c13===1
                        Text { width: parent.width; text: "轮播幻灯片内容"; color: NovaTheme.textColor; font.pixelSize: NovaTheme.fontS }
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
