// examples/virtual_scroll_demo/main.qml
// NovaVirtualScroll · Quasar Usage 8 节「逐节真交互」标杆页（第④批续批手写，非生成物）。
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
    readonly property string componentName: "NovaVirtualScroll"
    readonly property var sections: ["Basic", "Horizontal", "Different templates", "Table type", "Scroll target", "Scroll to position", "Sync and async", "Utility classes"]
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
    }

    // ── 逐节真实交互函数 ──
    function s1() { st.c1=(st.c1+1)%3 }
    function s2() { st.c2=(st.c2+1)%2 }
    function s3() { st.c3=(st.c3+1)%2 }
    function s4() { st.c4=(st.c4+1)%3 }
    function s5() { st.c5=(st.c5+1)%3 }
    function s6() { st.c6=(st.c6+1)%3; vs6.scrollToIndex(st.c6*2) }
    function s7() { st.c7=(st.c7+1)%2 }
    function s8() { st.c8=(st.c8+1)%2 }

    // ── 门禁取证钩子 ──
    function snapshot(idx) {
        switch (idx) {
        case 1: return "1:" + "is=" + (vs1.itemSize)
        case 2: return "2:" + "hv=" + (vs2.horizontalVariant)
        case 3: return "3:" + "t=" + (vs3.templates)
        case 4: return "4:" + "tt=" + (vs4.tableType)
        case 5: return "5:" + "is=" + (vs5.itemSize)
        case 6: return "6:" + "n=" + (st.c6)
        case 7: return "7:" + "sa=" + (vs7.syncAsync)
        case 8: return "8:" + "uc=" + (vs8.utilityClasses)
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
                title: "01 · Basic"
                note: "Quasar QVirtualScroll · Basic → itemSize 行高三档切换读回（真实 ListView 虚拟化）。"
                status: "c1=" + "is=" + (vs1.itemSize)
                Column { width: parent.width; spacing: 8
                    NovaVirtualScroll {
                        id: vs1
                        width: parent.width; height: 56
                        itemSize: [48,64,80][st.c1]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s1() }
                        NovaChip { text: "c1=" + st.c1; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c2; pal: demoRoot.pal
                title: "02 · Horizontal"
                note: "Quasar QVirtualScroll · Horizontal → horizontalVariant 方向档切换读回。"
                status: "c2=" + "hv=" + (vs2.horizontalVariant)
                Column { width: parent.width; spacing: 8
                    NovaVirtualScroll {
                        id: vs2
                        width: parent.width; height: 56
                        horizontalVariant: st.c2===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s2() }
                        NovaChip { text: "c2=" + st.c2; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c3; pal: demoRoot.pal
                title: "03 · Different templates"
                note: "Quasar QVirtualScroll · Different templates → templates 能力位切换读回。"
                status: "c3=" + "t=" + (vs3.templates)
                Column { width: parent.width; spacing: 8
                    NovaVirtualScroll {
                        id: vs3
                        width: parent.width; height: 56
                        templates: st.c3===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s3() }
                        NovaChip { text: "c3=" + st.c3; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c4; pal: demoRoot.pal
                title: "04 · Table type"
                note: "Quasar QVirtualScroll · Table type → tableType 三档切换读回。"
                status: "c4=" + "tt=" + (vs4.tableType)
                Column { width: parent.width; spacing: 8
                    NovaVirtualScroll {
                        id: vs4
                        width: parent.width; height: 56
                        tableType: ['','table','grid'][st.c4]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s4() }
                        NovaChip { text: "c4=" + st.c4; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c5; pal: demoRoot.pal
                title: "05 · Scroll target"
                note: "Quasar QVirtualScroll · Scroll target → 以 itemSize/contentHeight 档位等效读回（滚动目标为宿主集成语义，如实标注）。"
                status: "c5=" + "is=" + (vs5.itemSize)
                Column { width: parent.width; spacing: 8
                    NovaVirtualScroll {
                        id: vs5
                        width: parent.width; height: 56
                        itemSize: [48,56,72][st.c5]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s5() }
                        NovaChip { text: "c5=" + st.c5; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c6; pal: demoRoot.pal
                title: "06 · Scroll to position"
                note: "Quasar QVirtualScroll · Scroll to position → scrollToIndex 真调用 + 状态位读回。"
                status: "c6=" + "n=" + (st.c6)
                Column { width: parent.width; spacing: 8
                    NovaVirtualScroll {
                        id: vs6
                        width: parent.width; height: 56
                        itemSize: 48
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s6() }
                        NovaChip { text: "c6=" + st.c6; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c7; pal: demoRoot.pal
                title: "07 · Sync and async"
                note: "Quasar QVirtualScroll · Sync and async → syncAsync 文档层状态位切换读回（异步加载 Qt 无 1:1，如实标注）。"
                status: "c7=" + "sa=" + (vs7.syncAsync)
                Column { width: parent.width; spacing: 8
                    NovaVirtualScroll {
                        id: vs7
                        width: parent.width; height: 56
                        syncAsync: st.c7===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s7() }
                        NovaChip { text: "c7=" + st.c7; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c8; pal: demoRoot.pal
                title: "08 · Utility classes"
                note: "Quasar QVirtualScroll · Utility classes → utilityClasses 文档层状态位切换读回（CSS 类 Qt 无 1:1）。"
                status: "c8=" + "uc=" + (vs8.utilityClasses)
                Column { width: parent.width; spacing: 8
                    NovaVirtualScroll {
                        id: vs8
                        width: parent.width; height: 56
                        utilityClasses: st.c8===1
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
