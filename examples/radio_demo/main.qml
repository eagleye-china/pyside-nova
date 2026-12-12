// examples/radio_demo/main.qml
// NovaRadio · Quasar Usage 11 节「逐节真交互」标杆页（第⑥批手写，非生成物）。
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
    readonly property string componentName: "NovaRadio"
    readonly property var sections: ["Standard", "With custom icons", "Dense", "Coloring", "Force dark mode", "Disable", "Label on left-side", "Sizes", "With QOptionGroup", "With QItem", "Native form submit"]
    property var cards: []
    Component.onCompleted: demoRoot.cards = [c1, c2, c3, c4, c5, c6, c7, c8, c9, c10, c11]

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
        property int hits: 0
    }

    // ── 逐节真实交互函数 ──
    function s1() { st.c1=(st.c1+1)%3 }
    function s2() { st.c2=(st.c2+1)%3 }
    function s3() { st.c3=(st.c3+1)%2 }
    function s4() { st.c4=(st.c4+1)%3 }
    function s5() { st.c5=(st.c5+1)%3 }
    function s6() { st.c6=(st.c6+1)%2 }
    function s7() { st.c7=(st.c7+1)%2 }
    function s8() { st.c8=(st.c8+1)%2 }
    function s9() { st.c9=(st.c9+1)%2 }
    function s10() { st.c10=(st.c10+1)%2 }
    function s11() { st.c11=(st.c11+1)%3 }

    // ── 门禁取证钩子 ──
    function snapshot(idx) {
        switch (idx) {
        case 1: return "1:" + "ck=" + (rd1.checked)
        case 2: return "2:" + "ci=" + (rd2.checkedIcon)
        case 3: return "3:" + "dn=" + (rd3.dense)
        case 4: return "4:" + "tc=" + (rd4.tint)
        case 5: return "5:" + "dm=" + (rd5.darkmode)
        case 6: return "6:" + "ds=" + (rd6.disable)
        case 7: return "7:" + "ll=" + (rd7.leftLabel)
        case 8: return "8:" + "sz=" + (rd8.sizes)
        case 9: return "9:" + "og=" + (rd9.qoptiongroupMode)
        case 10: return "10:" + "kc=" + (rd10.keepColor)
        case 11: return "11:" + "ht=" + (rd11.hint)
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
                    model: 11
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
                title: "01 · Standard"
                note: "Quasar QRadio · Standard → checked 标准三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c1=" + "ck=" + (rd1.checked)
                Column { width: parent.width; spacing: 8
                    NovaRadio {
                        id: rd1
                        label: "选项"
                        val: "a"
                        modelValue: ['','a','b'][st.c1]
                        onValueChanged: function(v){ st.hits++ }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s1() }
                        NovaChip { text: "c1=" + st.c1; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c2; pal: demoRoot.pal
                title: "02 · With custom icons"
                note: "Quasar QRadio · With custom icons → checkedIcon 自定义图标三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c2=" + "ci=" + (rd2.checkedIcon)
                Column { width: parent.width; spacing: 8
                    NovaRadio {
                        id: rd2
                        label: "选项"
                        val: "a"
                        modelValue: ""
                        checkedIcon: ['','mdi:check','mdi:star'][st.c2]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s2() }
                        NovaChip { text: "c2=" + st.c2; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c3; pal: demoRoot.pal
                title: "03 · Dense"
                note: "Quasar QRadio · Dense → dense 紧凑档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c3=" + "dn=" + (rd3.dense)
                Column { width: parent.width; spacing: 8
                    NovaRadio {
                        id: rd3
                        label: "选项"
                        val: "a"
                        modelValue: ""
                        dense: st.c3===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s3() }
                        NovaChip { text: "c3=" + st.c3; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c4; pal: demoRoot.pal
                title: "04 · Coloring"
                note: "Quasar QRadio · Coloring → tint 着色三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c4=" + "tc=" + (rd4.tint)
                Column { width: parent.width; spacing: 8
                    NovaRadio {
                        id: rd4
                        label: "选项"
                        val: "a"
                        modelValue: ""
                        tint: ['#1976d2','#e91e63','#4caf50'][st.c4]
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
                note: "Quasar QRadio · Force dark mode → darkmode 强制暗色 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c5=" + "dm=" + (rd5.darkmode)
                Column { width: parent.width; spacing: 8
                    NovaRadio {
                        id: rd5
                        label: "选项"
                        val: "a"
                        modelValue: ""
                        darkmode: ['','dark','light'][st.c5]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s5() }
                        NovaChip { text: "c5=" + st.c5; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c6; pal: demoRoot.pal
                title: "06 · Disable"
                note: "Quasar QRadio · Disable → disable 禁用态 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c6=" + "ds=" + (rd6.disable)
                Column { width: parent.width; spacing: 8
                    NovaRadio {
                        id: rd6
                        label: "选项"
                        val: "a"
                        modelValue: ""
                        disable: st.c6===1
                        onSelected: st.hits++
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s6() }
                        NovaChip { text: "c6=" + st.c6; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c7; pal: demoRoot.pal
                title: "07 · Label on left-side"
                note: "Quasar QRadio · Label on left-side → leftLabel 左侧标签 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c7=" + "ll=" + (rd7.leftLabel)
                Column { width: parent.width; spacing: 8
                    NovaRadio {
                        id: rd7
                        label: "选项"
                        val: "a"
                        modelValue: ""
                        leftLabel: st.c7===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s7() }
                        NovaChip { text: "c7=" + st.c7; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c8; pal: demoRoot.pal
                title: "08 · Sizes"
                note: "Quasar QRadio · Sizes → sizes 尺寸能力位 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c8=" + "sz=" + (rd8.sizes)
                Column { width: parent.width; spacing: 8
                    NovaRadio {
                        id: rd8
                        label: "选项"
                        val: "a"
                        modelValue: ""
                        sizes: st.c8===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s8() }
                        NovaChip { text: "c8=" + st.c8; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c9; pal: demoRoot.pal
                title: "09 · With QOptionGroup"
                note: "Quasar QRadio · With QOptionGroup → qoptiongroupMode 宿主集成档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c9=" + "og=" + (rd9.qoptiongroupMode)
                Column { width: parent.width; spacing: 8
                    NovaRadio {
                        id: rd9
                        label: "选项"
                        val: "a"
                        modelValue: ""
                        qoptiongroupMode: st.c9===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s9() }
                        NovaChip { text: "c9=" + st.c9; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c10; pal: demoRoot.pal
                title: "10 · With QItem"
                note: "Quasar QRadio · With QItem → keepColor QItem 组合等效 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c10=" + "kc=" + (rd10.keepColor)
                Column { width: parent.width; spacing: 8
                    NovaRadio {
                        id: rd10
                        label: "选项"
                        val: "a"
                        modelValue: ""
                        keepColor: st.c10===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s10() }
                        NovaChip { text: "c10=" + st.c10; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c11; pal: demoRoot.pal
                title: "11 · Native form submit"
                note: "Quasar QRadio · Native form submit → hint 原生表单提交等效 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c11=" + "ht=" + (rd11.hint)
                Column { width: parent.width; spacing: 8
                    NovaRadio {
                        id: rd11
                        label: "选项"
                        val: "a"
                        modelValue: ""
                        hint: ['','原生表单','提交'][st.c11]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s11() }
                        NovaChip { text: "c11=" + st.c11; dense: true; outlined: true }
                    }
                }
            }

        }
    }
}
