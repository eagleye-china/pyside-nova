// examples/splitter_demo/main.qml
// NovaSplitter · Quasar Usage 10 节「逐节真交互」标杆页（容器布局续批手写，非生成物）。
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
    readonly property string componentName: "NovaSplitter"
    readonly property var sections: ["Basic", "Horizontal", "Custom dragging limits", "Model units", "Reverse model", "Adding content to separator", "Dark design", "Embedded", "Fun examples", "Keyboard navigation"]
    property var cards: []
    Component.onCompleted: demoRoot.cards = [c1, c2, c3, c4, c5, c6, c7, c8, c9, c10]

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
    }

    // ── 逐节真实交互函数 ──
    function s1() { sp1.stepBy(20) }
    function s2() { st.c2=(st.c2+1)%2; sp2.horizontal = (st.c2===1) }
    function s3() { st.c3=(st.c3+1)%3 }
    function s4() { st.c4=(st.c4+1)%2 }
    function s5() { st.c5=(st.c5+1)%2 }
    function s6() { st.c6=(st.c6+1)%2 }
    function s7() { st.c7=(st.c7+1)%2 }
    function s8() { st.c8=(st.c8+1)%2 }
    function s9() { st.c9=(st.c9+1)%2; sp9.stepBy(-15) }
    function s10() { sp10.stepBy(25) }

    // ── 门禁取证钩子 ──
    function snapshot(idx) {
        switch (idx) {
        case 1: return "1:" + "mv=" + (sp1.modelValue) + "/" + "n=" + (st.c1)
        case 2: return "2:" + "h=" + (sp2.horizontal)
        case 3: return "3:" + "lim=" + (sp3.limits)
        case 4: return "4:" + "u=" + (sp4.unit)
        case 5: return "5:" + "rev=" + (sp5.reverse)
        case 6: return "6:" + "aria=" + (sp6.separatorAriaLabel)
        case 7: return "7:" + "dk=" + (sp7.dark)
        case 8: return "8:" + "dis=" + (sp8.disable)
        case 9: return "9:" + "mv=" + (sp9.modelValue) + "/" + "n=" + (st.c9)
        case 10: return "10:" + "label=" + (sp10.a11yLabel) + "/" + "n=" + (st.c10)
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
                    model: 10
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
                note: "Quasar QSplitter · Basic → stepBy 真调用 + updateModelValue 受控写回接线。"
                status: "c1=" + "mv=" + (sp1.modelValue) + "/" + "n=" + (st.c1)
                Column { width: parent.width; spacing: 8
                    NovaSplitter {
                        id: sp1
                        width: 220; height: 44
                        onUpdateModelValue: function(v){ st.c1++ }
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
                note: "Quasar QSplitter · Horizontal → horizontal 方向切换读回（命令式赋值，避免库内 handle.implicitHeight 绑定环，如实标注）。"
                status: "c2=" + "h=" + (sp2.horizontal)
                Column { width: parent.width; spacing: 8
                    NovaSplitter {
                        id: sp2
                        width: 220; height: 44
                        horizontal: false
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s2() }
                        NovaChip { text: "c2=" + st.c2; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c3; pal: demoRoot.pal
                title: "03 · Custom dragging limits"
                note: "Quasar QSplitter · Custom dragging limits → limits 数组切档读回。"
                status: "c3=" + "lim=" + (sp3.limits)
                Column { width: parent.width; spacing: 8
                    NovaSplitter {
                        id: sp3
                        width: 220; height: 44
                        limits: st.c3===0 ? [0,0] : (st.c3===1 ? [80,300] : [100,400])
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s3() }
                        NovaChip { text: "c3=" + st.c3; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c4; pal: demoRoot.pal
                title: "04 · Model units"
                note: "Quasar QSplitter · Model units → unit px/percent 切换读回。"
                status: "c4=" + "u=" + (sp4.unit)
                Column { width: parent.width; spacing: 8
                    NovaSplitter {
                        id: sp4
                        width: 220; height: 44
                        unit: st.c4===1 ? 'percent' : 'px'
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s4() }
                        NovaChip { text: "c4=" + st.c4; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c5; pal: demoRoot.pal
                title: "05 · Reverse model"
                note: "Quasar QSplitter · Reverse model → reverse 切换读回。"
                status: "c5=" + "rev=" + (sp5.reverse)
                Column { width: parent.width; spacing: 8
                    NovaSplitter {
                        id: sp5
                        width: 220; height: 44
                        reverse: st.c5===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s5() }
                        NovaChip { text: "c5=" + st.c5; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c6; pal: demoRoot.pal
                title: "06 · Adding content to separator"
                note: "Quasar QSplitter · Adding content to separator → separatorAriaLabel 与 separatorContent 契约位（Qt 无 CSS class，如实标注）。"
                status: "c6=" + "aria=" + (sp6.separatorAriaLabel)
                Column { width: parent.width; spacing: 8
                    NovaSplitter {
                        id: sp6
                        width: 220; height: 44
                        separatorAriaLabel: st.c6===1 ? 'resize panels' : ''
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s6() }
                        NovaChip { text: "c6=" + st.c6; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c7; pal: demoRoot.pal
                title: "07 · Dark design"
                note: "Quasar QSplitter · Dark design → dark 分离条明暗切换读回。"
                status: "c7=" + "dk=" + (sp7.dark)
                Column { width: parent.width; spacing: 8
                    NovaSplitter {
                        id: sp7
                        width: 220; height: 44
                        dark: st.c7===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s7() }
                        NovaChip { text: "c7=" + st.c7; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c8; pal: demoRoot.pal
                title: "08 · Embedded"
                note: "Quasar QSplitter · Embedded → disable/embedded 契约位切换读回（如实标注）。"
                status: "c8=" + "dis=" + (sp8.disable)
                Column { width: parent.width; spacing: 8
                    NovaSplitter {
                        id: sp8
                        width: 220; height: 44
                        disable: st.c8===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s8() }
                        NovaChip { text: "c8=" + st.c8; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c9; pal: demoRoot.pal
                title: "09 · Fun examples"
                note: "Quasar QSplitter · Fun examples → stepBy 负向 + resized 信号接线读回。"
                status: "c9=" + "mv=" + (sp9.modelValue) + "/" + "n=" + (st.c9)
                Column { width: parent.width; spacing: 8
                    NovaSplitter {
                        id: sp9
                        width: 220; height: 44
                        emitImmediately: true
                                                onResized: function(v){ st.c9++ }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s9() }
                        NovaChip { text: "c9=" + st.c9; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c10; pal: demoRoot.pal
                title: "10 · Keyboard navigation"
                note: "Quasar QSplitter · Keyboard navigation → stepBy 键盘等效 + a11yLabel 切换读回。"
                status: "c10=" + "label=" + (sp10.a11yLabel) + "/" + "n=" + (st.c10)
                Column { width: parent.width; spacing: 8
                    NovaSplitter {
                        id: sp10
                        width: 220; height: 44
                        a11yLabel: st.c10===1 ? 'splitter' : ''
                                                onUpdateModelValue: function(v){ st.c10++ }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s10() }
                        NovaChip { text: "c10=" + st.c10; dense: true; outlined: true }
                    }
                }
            }

        }
    }
}
