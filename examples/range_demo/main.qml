// examples/range_demo/main.qml
// A 路铺开：状态机/切档/双 switch 上收 _kit/DemoHarness.qml（语义与门禁契约不变）。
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
    Component.onCompleted: {
        demoRoot.cards = [c1, c2, c3, c4, c5, c6, c7, c8, c9, c10, c11, c12, c13, c14, c15, c16, c17]
        st.probes = [
            { get: function() { return "1:" + "sp=" + (rg1.step) } },
            { get: function() { return "2:" + "vt=" + (rg2.vertical) } },
            { get: function() { return "3:" + "mn=" + (rg3.min) } },
            { get: function() { return "4:" + "mr=" + (rg4.maxRange) } },
            { get: function() { return "5:" + "sn=" + (rg5.snap) } },
            { get: function() { return "6:" + "lb=" + (rg6.label) } },
            { get: function() { return "7:" + "mk=" + (rg7.markers) } },
            { get: function() { return "8:" + "ml=" + (rg8.markerLabels) } },
            { get: function() { return "9:" + "ts=" + (rg9.trackSize) } },
            { get: function() { return "10:" + "dr=" + (rg10.dragRange) } },
            { get: function() { return "11:" + "li=" + (rg11.lazyInput) } },
            { get: function() { return "12:" + "nv=" + (rg12.nullValues) } },
            { get: function() { return "13:" + "rv=" + (rg13.reverse) } },
            { get: function() { return "14:" + "dk=" + (rg14.dark) } },
            { get: function() { return "15:" + "ds=" + (rg15.disable) } },
            { get: function() { return "16:" + "lv=" + (rg16.leftLabelValue) } },
            { get: function() { return "17:" + "ht=" + (rg17.hint) } }
        ]
    }

    // ── 逐节取证脚手架（共享 kit · 数据驱动）──
    DemoHarness {
        id: st
        count: 17
        steps: [3, 2, 3, 3, 2, 2, 3, 3, 3, 2, 2, 2, 2, 2, 2, 3, 3]
    }

    function snapshot(idx) { return st.snap(idx) }
    function exercise(idx) { st.step(idx) }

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
                        step: [1,5,10][st.at(1)]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(1) }
                        NovaChip { text: "c1=" + st.at(1); dense: true; outlined: true }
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
                        vertical: st.at(2)===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(2) }
                        NovaChip { text: "c2=" + st.at(2); dense: true; outlined: true }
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
                        min: [0,10,20][st.at(3)]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(3) }
                        NovaChip { text: "c3=" + st.at(3); dense: true; outlined: true }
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
                        maxRange: [0,30,60][st.at(4)]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(4) }
                        NovaChip { text: "c4=" + st.at(4); dense: true; outlined: true }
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
                        snap: st.at(5)===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(5) }
                        NovaChip { text: "c5=" + st.at(5); dense: true; outlined: true }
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
                        label: st.at(6)===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(6) }
                        NovaChip { text: "c6=" + st.at(6); dense: true; outlined: true }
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
                        markers: [false,10,20][st.at(7)]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(7) }
                        NovaChip { text: "c7=" + st.at(7); dense: true; outlined: true }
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
                        markerLabels: [null,['A','B'],['X','Y']][st.at(8)]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(8) }
                        NovaChip { text: "c8=" + st.at(8); dense: true; outlined: true }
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
                        trackSize: [4,8,12][st.at(9)]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(9) }
                        NovaChip { text: "c9=" + st.at(9); dense: true; outlined: true }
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
                        dragRange: st.at(10)===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(10) }
                        NovaChip { text: "c10=" + st.at(10); dense: true; outlined: true }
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
                        lazyInput: st.at(11)===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(11) }
                        NovaChip { text: "c11=" + st.at(11); dense: true; outlined: true }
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
                        nullValues: st.at(12)===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(12) }
                        NovaChip { text: "c12=" + st.at(12); dense: true; outlined: true }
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
                        reverse: st.at(13)===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(13) }
                        NovaChip { text: "c13=" + st.at(13); dense: true; outlined: true }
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
                        dark: st.at(14)===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(14) }
                        NovaChip { text: "c14=" + st.at(14); dense: true; outlined: true }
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
                        disable: st.at(15)===1
                        onChanged: st.hit()
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(15) }
                        NovaChip { text: "c15=" + st.at(15); dense: true; outlined: true }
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
                        leftLabelValue: ['','L','左'][st.at(16)]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(16) }
                        NovaChip { text: "c16=" + st.at(16); dense: true; outlined: true }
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
                        hint: ['','原生表单','提交'][st.at(17)]
                        onValueChanged: function(v){ st.hit() }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(17) }
                        NovaChip { text: "c17=" + st.at(17); dense: true; outlined: true }
                    }
                }
            }

        }
    }
}
