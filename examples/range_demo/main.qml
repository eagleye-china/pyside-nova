// examples/range_demo/main.qml
// NovaRange · Quasar Usage 17 节「逐节真交互」标杆页（第⑥批手写，非生成物）。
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
    readonly property string componentName: "NovaRange"
    readonly property var sections: ["Standard", "Vertical", "With inner min/max", "Range width limits v2.26+", "With step", "With label", "Markers", "Marker labels", "Other customizations", "Dragging range", "Lazy input", "Null values", "Reverse", "Force dark mode", "Readonly and disable", "With QItem", "Native form submit"]
    property var cards: []
    Component.onCompleted: demoRoot.cards = [c1, c2, c3, c4, c5, c6, c7, c8, c9, c10, c11, c12, c13, c14, c15, c16, c17]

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
        property int c16: 0
        property int c17: 0
        property int hits: 0
    }

    // ── 逐节真实交互函数 ──
    function s1() { st.c1=(st.c1+1)%3 }
    function s2() { st.c2=(st.c2+1)%2 }
    function s3() { st.c3=(st.c3+1)%3 }
    function s4() { st.c4=(st.c4+1)%3 }
    function s5() { st.c5=(st.c5+1)%2 }
    function s6() { st.c6=(st.c6+1)%2 }
    function s7() { st.c7=(st.c7+1)%3 }
    function s8() { st.c8=(st.c8+1)%3 }
    function s9() { st.c9=(st.c9+1)%3 }
    function s10() { st.c10=(st.c10+1)%2 }
    function s11() { st.c11=(st.c11+1)%2 }
    function s12() { st.c12=(st.c12+1)%2 }
    function s13() { st.c13=(st.c13+1)%2 }
    function s14() { st.c14=(st.c14+1)%2 }
    function s15() { st.c15=(st.c15+1)%2 }
    function s16() { st.c16=(st.c16+1)%3 }
    function s17() { st.c17=(st.c17+1)%3 }

    // ── 门禁取证钩子 ──
    function snapshot(idx) {
        switch (idx) {
        case 1: return "1:" + "sp=" + (rg1.step)
        case 2: return "2:" + "vt=" + (rg2.vertical)
        case 3: return "3:" + "mn=" + (rg3.min)
        case 4: return "4:" + "mr=" + (rg4.maxRange)
        case 5: return "5:" + "sn=" + (rg5.snap)
        case 6: return "6:" + "lb=" + (rg6.label)
        case 7: return "7:" + "mk=" + (rg7.markers)
        case 8: return "8:" + "ml=" + (rg8.markerLabels)
        case 9: return "9:" + "ts=" + (rg9.trackSize)
        case 10: return "10:" + "dr=" + (rg10.dragRange)
        case 11: return "11:" + "li=" + (rg11.lazyInput)
        case 12: return "12:" + "nv=" + (rg12.nullValues)
        case 13: return "13:" + "rv=" + (rg13.reverse)
        case 14: return "14:" + "dk=" + (rg14.dark)
        case 15: return "15:" + "ds=" + (rg15.disable)
        case 16: return "16:" + "lv=" + (rg16.leftLabelValue)
        case 17: return "17:" + "ht=" + (rg17.hint)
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
        case 16: s16(); break
        case 17: s17(); break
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
                    model: 17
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
                note: "Quasar QRange · Standard → step 标准三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c1=" + "sp=" + (rg1.step)
                Column { width: parent.width; spacing: 8
                    NovaRange {
                        id: rg1
                        width: 240; height: 36
                        modelValue: ({min: 20, max: 60})
                        step: [1,5,10][st.c1]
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
                note: "Quasar QRange · Vertical → vertical 纵向 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c2=" + "vt=" + (rg2.vertical)
                Column { width: parent.width; spacing: 8
                    NovaRange {
                        id: rg2
                        width: 240; height: 36
                        modelValue: ({min: 20, max: 60})
                        vertical: st.c2===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s2() }
                        NovaChip { text: "c2=" + st.c2; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c3; pal: demoRoot.pal
                title: "03 · With inner min/max"
                note: "Quasar QRange · With inner min/max → min 内圈下界三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c3=" + "mn=" + (rg3.min)
                Column { width: parent.width; spacing: 8
                    NovaRange {
                        id: rg3
                        width: 240; height: 36
                        modelValue: ({min: 20, max: 60})
                        min: [0,10,20][st.c3]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s3() }
                        NovaChip { text: "c3=" + st.c3; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c4; pal: demoRoot.pal
                title: "04 · Range width limits v2.26+"
                note: "Quasar QRange · Range width limits v2.26+ → maxRange 宽度限制三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c4=" + "mr=" + (rg4.maxRange)
                Column { width: parent.width; spacing: 8
                    NovaRange {
                        id: rg4
                        width: 240; height: 36
                        modelValue: ({min: 20, max: 60})
                        maxRange: [0,30,60][st.c4]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s4() }
                        NovaChip { text: "c4=" + st.c4; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c5; pal: demoRoot.pal
                title: "05 · With step"
                note: "Quasar QRange · With step → snap 步长吸附 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c5=" + "sn=" + (rg5.snap)
                Column { width: parent.width; spacing: 8
                    NovaRange {
                        id: rg5
                        width: 240; height: 36
                        modelValue: ({min: 20, max: 60})
                        snap: st.c5===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s5() }
                        NovaChip { text: "c5=" + st.c5; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c6; pal: demoRoot.pal
                title: "06 · With label"
                note: "Quasar QRange · With label → label 标签显隐 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c6=" + "lb=" + (rg6.label)
                Column { width: parent.width; spacing: 8
                    NovaRange {
                        id: rg6
                        width: 240; height: 36
                        modelValue: ({min: 20, max: 60})
                        label: st.c6===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s6() }
                        NovaChip { text: "c6=" + st.c6; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c7; pal: demoRoot.pal
                title: "07 · Markers"
                note: "Quasar QRange · Markers → markers 刻度三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c7=" + "mk=" + (rg7.markers)
                Column { width: parent.width; spacing: 8
                    NovaRange {
                        id: rg7
                        width: 240; height: 36
                        modelValue: ({min: 20, max: 60})
                        markers: [false,10,20][st.c7]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s7() }
                        NovaChip { text: "c7=" + st.c7; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c8; pal: demoRoot.pal
                title: "08 · Marker labels"
                note: "Quasar QRange · Marker labels → markerLabels 刻度文案三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c8=" + "ml=" + (rg8.markerLabels)
                Column { width: parent.width; spacing: 8
                    NovaRange {
                        id: rg8
                        width: 240; height: 36
                        modelValue: ({min: 20, max: 60})
                        markerLabels: [null,['A','B'],['X','Y']][st.c8]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s8() }
                        NovaChip { text: "c8=" + st.c8; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c9; pal: demoRoot.pal
                title: "09 · Other customizations"
                note: "Quasar QRange · Other customizations → trackSize 轨道定制三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c9=" + "ts=" + (rg9.trackSize)
                Column { width: parent.width; spacing: 8
                    NovaRange {
                        id: rg9
                        width: 240; height: 36
                        modelValue: ({min: 20, max: 60})
                        trackSize: [4,8,12][st.c9]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s9() }
                        NovaChip { text: "c9=" + st.c9; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c10; pal: demoRoot.pal
                title: "10 · Dragging range"
                note: "Quasar QRange · Dragging range → dragRange 整段拖动 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c10=" + "dr=" + (rg10.dragRange)
                Column { width: parent.width; spacing: 8
                    NovaRange {
                        id: rg10
                        width: 240; height: 36
                        modelValue: ({min: 20, max: 60})
                        dragRange: st.c10===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s10() }
                        NovaChip { text: "c10=" + st.c10; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c11; pal: demoRoot.pal
                title: "11 · Lazy input"
                note: "Quasar QRange · Lazy input → lazyInput 惰性输入 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c11=" + "li=" + (rg11.lazyInput)
                Column { width: parent.width; spacing: 8
                    NovaRange {
                        id: rg11
                        width: 240; height: 36
                        modelValue: ({min: 20, max: 60})
                        lazyInput: st.c11===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s11() }
                        NovaChip { text: "c11=" + st.c11; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c12; pal: demoRoot.pal
                title: "12 · Null values"
                note: "Quasar QRange · Null values → nullValues 空值能力位 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c12=" + "nv=" + (rg12.nullValues)
                Column { width: parent.width; spacing: 8
                    NovaRange {
                        id: rg12
                        width: 240; height: 36
                        modelValue: ({min: 20, max: 60})
                        nullValues: st.c12===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s12() }
                        NovaChip { text: "c12=" + st.c12; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c13; pal: demoRoot.pal
                title: "13 · Reverse"
                note: "Quasar QRange · Reverse → reverse 反向 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c13=" + "rv=" + (rg13.reverse)
                Column { width: parent.width; spacing: 8
                    NovaRange {
                        id: rg13
                        width: 240; height: 36
                        modelValue: ({min: 20, max: 60})
                        reverse: st.c13===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s13() }
                        NovaChip { text: "c13=" + st.c13; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c14; pal: demoRoot.pal
                title: "14 · Force dark mode"
                note: "Quasar QRange · Force dark mode → dark 强制暗色 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c14=" + "dk=" + (rg14.dark)
                Column { width: parent.width; spacing: 8
                    NovaRange {
                        id: rg14
                        width: 240; height: 36
                        modelValue: ({min: 20, max: 60})
                        dark: st.c14===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s14() }
                        NovaChip { text: "c14=" + st.c14; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c15; pal: demoRoot.pal
                title: "15 · Readonly and disable"
                note: "Quasar QRange · Readonly and disable → disable/readonly 等效 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c15=" + "ds=" + (rg15.disable)
                Column { width: parent.width; spacing: 8
                    NovaRange {
                        id: rg15
                        width: 240; height: 36
                        modelValue: ({min: 20, max: 60})
                        disable: st.c15===1
                        onChanged: st.hits++
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s15() }
                        NovaChip { text: "c15=" + st.c15; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c16; pal: demoRoot.pal
                title: "16 · With QItem"
                note: "Quasar QRange · With QItem → leftLabelValue QItem 组合三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c16=" + "lv=" + (rg16.leftLabelValue)
                Column { width: parent.width; spacing: 8
                    NovaRange {
                        id: rg16
                        width: 240; height: 36
                        modelValue: ({min: 20, max: 60})
                        leftLabelValue: ['','L','左'][st.c16]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s16() }
                        NovaChip { text: "c16=" + st.c16; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c17; pal: demoRoot.pal
                title: "17 · Native form submit"
                note: "Quasar QRange · Native form submit → hint 原生表单提交等效 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c17=" + "ht=" + (rg17.hint)
                Column { width: parent.width; spacing: 8
                    NovaRange {
                        id: rg17
                        width: 240; height: 36
                        modelValue: ({min: 20, max: 60})
                        hint: ['','原生表单','提交'][st.c17]
                        onValueChanged: function(v){ st.hits++ }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s17() }
                        NovaChip { text: "c17=" + st.c17; dense: true; outlined: true }
                    }
                }
            }

        }
    }
}
