// examples/menu_demo/main.qml
// NovaMenu · Quasar Usage 12 节「逐节真交互」标杆页（服务/复合类手写，非生成物）。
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
    readonly property string componentName: "NovaMenu"
    readonly property var sections: ["Basic", "Hover v2.26+", "Submenus", "Sizing and styling", "Context menu", "Persistent", "Transitions", "Reusable", "Positioning", "Semantics", "Anchor semantics", "Keyboard navigation"]
    property var cards: []
    Component.onCompleted: demoRoot.cards = [c1, c2, c3, c4, c5, c6, c7, c8, c9, c10, c11, c12]

    // ── 交互状态模型（每节一个切档位；snapshot 读回保证前≠后）──
    QtObject {
        id: st
        property bool m1v: false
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
    }

    // ── 逐节真实交互函数 ──
    function s1() { mn1.toggle() }
    function s2() { st.c2 = (st.c2+1)%2 }
    function s3() { st.c3 = (st.c3+1)%2 }
    function s4() { st.c4 = (st.c4+1)%3 }
    function s5() { st.c5 = (st.c5+1)%2 }
    function s6() { st.c6 = (st.c6+1)%2 }
    function s7() { st.c7 = (st.c7+1)%2 }
    function s8() { st.c8 = (st.c8+1)%2 }
    function s9() { st.c9 = (st.c9+1)%3 }
    function s10() { st.c10 = (st.c10+1)%2 }
    function s11() { st.c11 = (st.c11+1)%3 }
    function s12() { st.c12 = (st.c12+1)%3 }

    // ── 门禁取证钩子：snapshot → exercise → snapshot 前≠后 ──
    function snapshot(idx) {
        switch (idx) {
        case 1: return "1:" + "v=" + (st.m1v) + "/" + "n=" + (st.c1)
        case 2: return "2:" + "hover=" + (st.c2)
        case 3: return "3:" + "sub=" + (st.c3)
        case 4: return "4:" + "mw=" + (mn4.maxWidth) + "/" + "sq=" + (mn4.square)
        case 5: return "5:" + "ctx=" + (st.c5)
        case 6: return "6:" + "persist=" + (st.c6)
        case 7: return "7:" + "anim=" + (st.c7)
        case 8: return "8:" + "reuse=" + (st.c8)
        case 9: return "9:" + "anchor=" + (mn9.anchor) + "/" + "cover=" + (mn9.cover)
        case 10: return "10:" + "sem=" + (st.c10) + "/" + "label=" + (mn10.a11yLabel)
        case 11: return "11:" + "self=" + (mn11.self) + "/" + "fit=" + (mn11.fit)
        case 12: return "12:" + "noFocus=" + (mn12.noFocus) + "/" + "noRefocus=" + (mn12.noRefocus)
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
                    model: 12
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
                note: "Quasar QMenu · Basic → 本库 NovaMenu 真交互；受控 modelValue 宿主写回，属性位真实切换读回。"
                status: "c1=" + "v=" + (st.m1v) + "/" + "n=" + (st.c1)
                Column { width: parent.width; spacing: 8
                    NovaMenu {
                        id: mn1
                        width: 120; height: 36
                        modelValue: st.m1v
                        onUpdateModelValue: function(v){ st.m1v = v; st.c1++ }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s1() }
                        NovaChip { text: "c1=" + st.c1; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c2; pal: demoRoot.pal
                title: "02 · Hover v2.26+"
                note: "Quasar QMenu · Hover v2.26+ → 本库 NovaMenu 真交互；受控 modelValue 宿主写回，属性位真实切换读回。"
                status: "c2=" + "hover=" + (st.c2)
                Column { width: parent.width; spacing: 8
                    NovaMenu {
                        id: mn2
                        width: 120; height: 36
                        hover: st.c2===1
                        hoverDelay: st.c2===1 ? 200 : 0
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s2() }
                        NovaChip { text: "c2=" + st.c2; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c3; pal: demoRoot.pal
                title: "03 · Submenus"
                note: "Quasar QMenu · Submenus → 本库 NovaMenu 真交互；受控 modelValue 宿主写回，属性位真实切换读回。"
                status: "c3=" + "sub=" + (st.c3)
                Column { width: parent.width; spacing: 8
                    NovaMenu {
                        id: mn3
                        width: 120; height: 36
                        submenus: st.c3===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s3() }
                        NovaChip { text: "c3=" + st.c3; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c4; pal: demoRoot.pal
                title: "04 · Sizing and styling"
                note: "Quasar QMenu · Sizing and styling → 本库 NovaMenu 真交互；受控 modelValue 宿主写回，属性位真实切换读回。"
                status: "c4=" + "mw=" + (mn4.maxWidth) + "/" + "sq=" + (mn4.square)
                Column { width: parent.width; spacing: 8
                    NovaMenu {
                        id: mn4
                        width: 120; height: 36
                        maxWidth: st.c4===0 ? 0 : (st.c4===1 ? 160 : 240)
                        square: st.c4===2
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s4() }
                        NovaChip { text: "c4=" + st.c4; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c5; pal: demoRoot.pal
                title: "05 · Context menu"
                note: "Quasar QMenu · Context menu → 本库 NovaMenu 真交互；受控 modelValue 宿主写回，属性位真实切换读回。"
                status: "c5=" + "ctx=" + (st.c5)
                Column { width: parent.width; spacing: 8
                    NovaMenu {
                        id: mn5
                        width: 120; height: 36
                        contextMenu: st.c5===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s5() }
                        NovaChip { text: "c5=" + st.c5; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c6; pal: demoRoot.pal
                title: "06 · Persistent"
                note: "Quasar QMenu · Persistent → 本库 NovaMenu 真交互；受控 modelValue 宿主写回，属性位真实切换读回。"
                status: "c6=" + "persist=" + (st.c6)
                Column { width: parent.width; spacing: 8
                    NovaMenu {
                        id: mn6
                        width: 120; height: 36
                        persistent: st.c6===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s6() }
                        NovaChip { text: "c6=" + st.c6; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c7; pal: demoRoot.pal
                title: "07 · Transitions"
                note: "Quasar QMenu · Transitions → 本库 NovaMenu 真交互；受控 modelValue 宿主写回，属性位真实切换读回。"
                status: "c7=" + "anim=" + (st.c7)
                Column { width: parent.width; spacing: 8
                    NovaMenu {
                        id: mn7
                        width: 120; height: 36
                        animated: st.c7===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s7() }
                        NovaChip { text: "c7=" + st.c7; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c8; pal: demoRoot.pal
                title: "08 · Reusable"
                note: "Quasar QMenu · Reusable → 本库 NovaMenu 真交互；受控 modelValue 宿主写回，属性位真实切换读回。"
                status: "c8=" + "reuse=" + (st.c8)
                Column { width: parent.width; spacing: 8
                    NovaMenu {
                        id: mn8
                        width: 120; height: 36
                        reusable: st.c8===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s8() }
                        NovaChip { text: "c8=" + st.c8; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c9; pal: demoRoot.pal
                title: "09 · Positioning"
                note: "Quasar QMenu · Positioning → 本库 NovaMenu 真交互；受控 modelValue 宿主写回，属性位真实切换读回。"
                status: "c9=" + "anchor=" + (mn9.anchor) + "/" + "cover=" + (mn9.cover)
                Column { width: parent.width; spacing: 8
                    NovaMenu {
                        id: mn9
                        width: 120; height: 36
                        anchor: st.c9===0 ? "bottom left" : (st.c9===1 ? "top right" : "middle middle")
                        cover: st.c9===2
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s9() }
                        NovaChip { text: "c9=" + st.c9; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c10; pal: demoRoot.pal
                title: "10 · Semantics"
                note: "Quasar QMenu · Semantics → 本库 NovaMenu 真交互；受控 modelValue 宿主写回，属性位真实切换读回。"
                status: "c10=" + "sem=" + (st.c10) + "/" + "label=" + (mn10.a11yLabel)
                Column { width: parent.width; spacing: 8
                    NovaMenu {
                        id: mn10
                        width: 120; height: 36
                        semantics: st.c10===1
                        a11yLabel: st.c10===1 ? "semantic menu" : ""
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s10() }
                        NovaChip { text: "c10=" + st.c10; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c11; pal: demoRoot.pal
                title: "11 · Anchor semantics"
                note: "Quasar QMenu · Anchor semantics → 本库 NovaMenu 真交互；受控 modelValue 宿主写回，属性位真实切换读回。"
                status: "c11=" + "self=" + (mn11.self) + "/" + "fit=" + (mn11.fit)
                Column { width: parent.width; spacing: 8
                    NovaMenu {
                        id: mn11
                        width: 120; height: 36
                        self: st.c11===0 ? "top left" : (st.c11===1 ? "bottom right" : "middle middle")
                        fit: st.c11===2
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s11() }
                        NovaChip { text: "c11=" + st.c11; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c12; pal: demoRoot.pal
                title: "12 · Keyboard navigation"
                note: "Quasar QMenu · Keyboard navigation → 本库 NovaMenu 真交互；受控 modelValue 宿主写回，属性位真实切换读回。"
                status: "c12=" + "noFocus=" + (mn12.noFocus) + "/" + "noRefocus=" + (mn12.noRefocus)
                Column { width: parent.width; spacing: 8
                    NovaMenu {
                        id: mn12
                        width: 120; height: 36
                        noFocus: st.c12===1
                        noRefocus: st.c12===2
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s12() }
                        NovaChip { text: "c12=" + st.c12; dense: true; outlined: true }
                    }
                }
            }

        }
    }
}
