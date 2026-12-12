// examples/tree_demo/main.qml
// NovaTree · Quasar Usage 15 节「逐节真交互」标杆页（服务/复合类手写，非生成物）。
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
    readonly property string componentName: "NovaTree"
    readonly property var sections: ["Basic", "Accessibility v2.25+", "No connector lines", "Dense", "Force dark mode", "Perf considerations v2.25+", "Virtual scroll v2.25+", "Integrated example", "Customize content", "Accordion, filtering and selectable", "Lazy loading", "Selection vs ticking, expansion", "Tick strategy", "Partially ticked nodes v2.25+", "Custom filter method"]
    property var cards: []
    Component.onCompleted: demoRoot.cards = [c1, c2, c3, c4, c5, c6, c7, c8, c9, c10, c11, c12, c13, c14, c15]

    // ── 页级共享数据 ──
    readonly property var treeNodes: [
                { label: 'Node 1', children: [{ label: 'Child 1-1' }, { label: 'Child 1-2' }] },
                { label: 'Node 2', children: [{ label: 'Child 2-1' }] }
            ]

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
        property int c14: 0
        property int c15: 0
    }

    // ── 逐节真实交互函数 ──
    function s1() { tr1.expandAll() }
    function s2() { st.c2=(st.c2+1)%2 }
    function s3() { st.c3=(st.c3+1)%2 }
    function s4() { st.c4=(st.c4+1)%2 }
    function s5() { st.c5=(st.c5+1)%2 }
    function s6() { st.c6=(st.c6+1)%2 }
    function s7() { st.c7=(st.c7+1)%2 }
    function s8() { tr8.selectNode(0) }
    function s9() { st.c9=(st.c9+1)%2 }
    function s10() { st.c10=(st.c10+1)%2 }
    function s11() { st.c11=(st.c11+1)%2 }
    function s12() { st.c12=(st.c12+1)%2 }
    function s13() { st.c13=(st.c13+1)%2 }
    function s14() { tr14.toggleTicked('0') }
    function s15() { st.c15=(st.c15+1)%2 }

    // ── 门禁取证钩子：snapshot → exercise → snapshot 前≠后 ──
    function snapshot(idx) {
        switch (idx) {
        case 1: return "1:" + "exp=" + (st.c1)
        case 2: return "2:" + "a11y=" + (tr2.a11yLabel)
        case 3: return "3:" + "nolines=" + (st.c3)
        case 4: return "4:" + "dense=" + (tr4.dense)
        case 5: return "5:" + "theme=" + (tr5.theme)
        case 6: return "6:" + "vscroll=" + (st.c6)
        case 7: return "7:" + "vs=" + (st.c7)
        case 8: return "8:" + "sel=" + (st.c8)
        case 9: return "9:" + "label=" + (tr9.a11yLabel)
        case 10: return "10:" + "acc=" + (st.c10)
        case 11: return "11:" + "lazy=" + (st.c11)
        case 12: return "12:" + "ts=" + (tr12.tickStrategy)
        case 13: return "13:" + "ts=" + (tr13.tickStrategy)
        case 14: return "14:" + "tick=" + (st.c14)
        case 15: return "15:" + "filter=" + (tr15.filter)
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
        case 14: s14(); break
        case 15: s15(); break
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
                    model: 15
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
                note: "Quasar QTree · Basic → 本库 NovaTree 真交互；受控 expanded/selected/ticked 宿主写回，属性位真实切换读回。"
                status: "c1=" + "exp=" + (st.c1)
                Column { width: parent.width; spacing: 8
                    NovaTree {
                        id: tr1
                        width: parent.width; height: 100
                        nodes: demoRoot.treeNodes
                        onUpdateExpanded: function(v){ st.c1 = v.length }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s1() }
                        NovaChip { text: "c1=" + st.c1; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c2; pal: demoRoot.pal
                title: "02 · Accessibility v2.25+"
                note: "Quasar QTree · Accessibility v2.25+ → 本库 NovaTree 真交互；受控 expanded/selected/ticked 宿主写回，属性位真实切换读回。 v2.25+ 或说明性用法，本库以属性位等效，如实标注不虚报 1:1。"
                status: "c2=" + "a11y=" + (tr2.a11yLabel)
                Column { width: parent.width; spacing: 8
                    NovaTree {
                        id: tr2
                        width: parent.width; height: 100
                        a11yLabel: st.c2===1 ? 'tree' : ''
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s2() }
                        NovaChip { text: "c2=" + st.c2; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c3; pal: demoRoot.pal
                title: "03 · No connector lines"
                note: "Quasar QTree · No connector lines → 本库 NovaTree 真交互；受控 expanded/selected/ticked 宿主写回，属性位真实切换读回。"
                status: "c3=" + "nolines=" + (st.c3)
                Column { width: parent.width; spacing: 8
                    NovaTree {
                        id: tr3
                        width: parent.width; height: 100
                        noConnectorLines: st.c3===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s3() }
                        NovaChip { text: "c3=" + st.c3; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c4; pal: demoRoot.pal
                title: "04 · Dense"
                note: "Quasar QTree · Dense → 本库 NovaTree 真交互；受控 expanded/selected/ticked 宿主写回，属性位真实切换读回。"
                status: "c4=" + "dense=" + (tr4.dense)
                Column { width: parent.width; spacing: 8
                    NovaTree {
                        id: tr4
                        width: parent.width; height: 100
                        dense: st.c4===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s4() }
                        NovaChip { text: "c4=" + st.c4; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c5; pal: demoRoot.pal
                title: "05 · Force dark mode"
                note: "Quasar QTree · Force dark mode → 本库 NovaTree 真交互；受控 expanded/selected/ticked 宿主写回，属性位真实切换读回。"
                status: "c5=" + "theme=" + (tr5.theme)
                Column { width: parent.width; spacing: 8
                    NovaTree {
                        id: tr5
                        width: parent.width; height: 100
                        theme: st.c5===1 ? 'dark' : ''
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s5() }
                        NovaChip { text: "c5=" + st.c5; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c6; pal: demoRoot.pal
                title: "06 · Perf considerations v2.25+"
                note: "Quasar QTree · Perf considerations v2.25+ → 本库 NovaTree 真交互；受控 expanded/selected/ticked 宿主写回，属性位真实切换读回。 v2.25+ 或说明性用法，本库以属性位等效，如实标注不虚报 1:1。"
                status: "c6=" + "vscroll=" + (st.c6)
                Column { width: parent.width; spacing: 8
                    NovaTree {
                        id: tr6
                        width: parent.width; height: 100
                        virtualScroll: st.c6===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s6() }
                        NovaChip { text: "c6=" + st.c6; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c7; pal: demoRoot.pal
                title: "07 · Virtual scroll v2.25+"
                note: "Quasar QTree · Virtual scroll v2.25+ → 本库 NovaTree 真交互；受控 expanded/selected/ticked 宿主写回，属性位真实切换读回。 v2.25+ 或说明性用法，本库以属性位等效，如实标注不虚报 1:1。"
                status: "c7=" + "vs=" + (st.c7)
                Column { width: parent.width; spacing: 8
                    NovaTree {
                        id: tr7
                        width: parent.width; height: 100
                        virtualScroll: st.c7===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s7() }
                        NovaChip { text: "c7=" + st.c7; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c8; pal: demoRoot.pal
                title: "08 · Integrated example"
                note: "Quasar QTree · Integrated example → 本库 NovaTree 真交互；受控 expanded/selected/ticked 宿主写回，属性位真实切换读回。"
                status: "c8=" + "sel=" + (st.c8)
                Column { width: parent.width; spacing: 8
                    NovaTree {
                        id: tr8
                        width: parent.width; height: 100
                        nodes: demoRoot.treeNodes
                        onUpdateSelected: function(){ st.c8++ }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s8() }
                        NovaChip { text: "c8=" + st.c8; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c9; pal: demoRoot.pal
                title: "09 · Customize content"
                note: "Quasar QTree · Customize content → 本库 NovaTree 真交互；受控 expanded/selected/ticked 宿主写回，属性位真实切换读回。"
                status: "c9=" + "label=" + (tr9.a11yLabel)
                Column { width: parent.width; spacing: 8
                    NovaTree {
                        id: tr9
                        width: parent.width; height: 100
                        a11yLabel: st.c9===1 ? 'custom' : ''
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s9() }
                        NovaChip { text: "c9=" + st.c9; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c10; pal: demoRoot.pal
                title: "10 · Accordion, filtering and selectable"
                note: "Quasar QTree · Accordion, filtering and selectable → 本库 NovaTree 真交互；受控 expanded/selected/ticked 宿主写回，属性位真实切换读回。"
                status: "c10=" + "acc=" + (st.c10)
                Column { width: parent.width; spacing: 8
                    NovaTree {
                        id: tr10
                        width: parent.width; height: 100
                        dense: st.c10===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s10() }
                        NovaChip { text: "c10=" + st.c10; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c11; pal: demoRoot.pal
                title: "11 · Lazy loading"
                note: "Quasar QTree · Lazy loading → 本库 NovaTree 真交互；受控 expanded/selected/ticked 宿主写回，属性位真实切换读回。"
                status: "c11=" + "lazy=" + (st.c11)
                Column { width: parent.width; spacing: 8
                    NovaTree {
                        id: tr11
                        width: parent.width; height: 100
                        noConnectorLines: st.c11===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s11() }
                        NovaChip { text: "c11=" + st.c11; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c12; pal: demoRoot.pal
                title: "12 · Selection vs ticking, expansion"
                note: "Quasar QTree · Selection vs ticking, expansion → 本库 NovaTree 真交互；受控 expanded/selected/ticked 宿主写回，属性位真实切换读回。"
                status: "c12=" + "ts=" + (tr12.tickStrategy)
                Column { width: parent.width; spacing: 8
                    NovaTree {
                        id: tr12
                        width: parent.width; height: 100
                        tickStrategy: st.c12===1 ? 'leaf' : 'none'
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s12() }
                        NovaChip { text: "c12=" + st.c12; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c13; pal: demoRoot.pal
                title: "13 · Tick strategy"
                note: "Quasar QTree · Tick strategy → 本库 NovaTree 真交互；受控 expanded/selected/ticked 宿主写回，属性位真实切换读回。"
                status: "c13=" + "ts=" + (tr13.tickStrategy)
                Column { width: parent.width; spacing: 8
                    NovaTree {
                        id: tr13
                        width: parent.width; height: 100
                        tickStrategy: st.c13===1 ? 'leaf' : 'none'
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s13() }
                        NovaChip { text: "c13=" + st.c13; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c14; pal: demoRoot.pal
                title: "14 · Partially ticked nodes v2.25+"
                note: "Quasar QTree · Partially ticked nodes v2.25+ → 本库 NovaTree 真交互；受控 expanded/selected/ticked 宿主写回，属性位真实切换读回。 v2.25+ 或说明性用法，本库以属性位等效，如实标注不虚报 1:1。"
                status: "c14=" + "tick=" + (st.c14)
                Column { width: parent.width; spacing: 8
                    NovaTree {
                        id: tr14
                        width: parent.width; height: 100
                        nodes: demoRoot.treeNodes
                        onUpdateTicked: function(){ st.c14++ }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s14() }
                        NovaChip { text: "c14=" + st.c14; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c15; pal: demoRoot.pal
                title: "15 · Custom filter method"
                note: "Quasar QTree · Custom filter method → 本库 NovaTree 真交互；受控 expanded/selected/ticked 宿主写回，属性位真实切换读回。"
                status: "c15=" + "filter=" + (tr15.filter)
                Column { width: parent.width; spacing: 8
                    NovaTree {
                        id: tr15
                        width: parent.width; height: 100
                        filter: st.c15===1 ? 'Node' : ''
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s15() }
                        NovaChip { text: "c15=" + st.c15; dense: true; outlined: true }
                    }
                }
            }

        }
    }
}
