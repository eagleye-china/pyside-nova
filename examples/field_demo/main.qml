// examples/field_demo/main.qml
// A 路铺开：状态机/切档/双 switch 上收 _kit/DemoHarness.qml（语义与门禁契约不变）。
// NovaField · Quasar Usage 18 节「逐节真交互」标杆页（第⑥批手写，非生成物）。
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
    readonly property string componentName: "NovaField"
    readonly property var sections: ["Overview", "Coloring", "Standard", "Filled", "Outlined", "Standout", "Borderless", "Rounded design", "Square borders", "Force dark mode", "Clearable", "Control types", "Prefix and suffix", "Custom Label", "Slots with QBtn type “submit”", "Loading state", "Internal validation", "External validation"]
    property var cards: []
    Component.onCompleted: {
        demoRoot.cards = [c1, c2, c3, c4, c5, c6, c7, c8, c9, c10, c11, c12, c13, c14, c15, c16, c17, c18]
        st.probes = [
            { get: function() { return "1:" + "lb=" + (fd1.label) } },
            { get: function() { return "2:" + "tc=" + (fd2.tint) } },
            { get: function() { return "3:" + "sl=" + (fd3.stackLabel) } },
            { get: function() { return "4:" + "fl=" + (fd4.filled) } },
            { get: function() { return "5:" + "ol=" + (fd5.outlined) } },
            { get: function() { return "6:" + "sd=" + (fd6.standout) } },
            { get: function() { return "7:" + "bl=" + (fd7.borderless) } },
            { get: function() { return "8:" + "rd=" + (fd8.rounded) } },
            { get: function() { return "9:" + "sq=" + (fd9.square) } },
            { get: function() { return "10:" + "fd=" + (fd10.forceDark) } },
            { get: function() { return "11:" + "cl=" + (fd11.clearable) } },
            { get: function() { return "12:" + "ch=" + (fd12.customControlH) } },
            { get: function() { return "13:" + "pf=" + (fd13.prefix) } },
            { get: function() { return "14:" + "ls=" + (fd14.labelSlot) } },
            { get: function() { return "15:" + "bs=" + (fd15.bottomSlots) } },
            { get: function() { return "16:" + "ld=" + (fd16.loading) } },
            { get: function() { return "17:" + "er=" + (fd17.error) } },
            { get: function() { return "18:" + "em=" + (fd18.errorMessage) } }
        ]
    }

    // ── 逐节取证脚手架（共享 kit · 数据驱动）──
    DemoHarness {
        id: st
        count: 18
        steps: [3, 3, 2, 2, 2, 2, 2, 2, 2, 3, 2, 3, 3, 2, 2, 2, 2, 3]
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
                    model: 18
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
                title: "01 · Overview"
                note: "Quasar QField · Overview → label 概览三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c1=" + "lb=" + (fd1.label)
                Column { width: parent.width; spacing: 8
                    NovaField {
                        id: fd1
                        hint: "提示"
                        width: 240
                        label: ['字段','名称','邮箱'][st.at(1)]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(1) }
                        NovaChip { text: "c1=" + st.at(1); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c2; pal: demoRoot.pal
                title: "02 · Coloring"
                note: "Quasar QField · Coloring → tint 基调色三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c2=" + "tc=" + (fd2.tint)
                Column { width: parent.width; spacing: 8
                    NovaField {
                        id: fd2
                        label: "字段"
                        hint: "提示"
                        width: 240
                        tint: ['#1976d2','#e91e63','#4caf50'][st.at(2)]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(2) }
                        NovaChip { text: "c2=" + st.at(2); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c3; pal: demoRoot.pal
                title: "03 · Standard"
                note: "Quasar QField · Standard → stackLabel 标准档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c3=" + "sl=" + (fd3.stackLabel)
                Column { width: parent.width; spacing: 8
                    NovaField {
                        id: fd3
                        label: "字段"
                        hint: "提示"
                        width: 240
                        stackLabel: st.at(3)===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(3) }
                        NovaChip { text: "c3=" + st.at(3); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c4; pal: demoRoot.pal
                title: "04 · Filled"
                note: "Quasar QField · Filled → filled 填充型 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c4=" + "fl=" + (fd4.filled)
                Column { width: parent.width; spacing: 8
                    NovaField {
                        id: fd4
                        label: "字段"
                        hint: "提示"
                        width: 240
                        filled: st.at(4)===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(4) }
                        NovaChip { text: "c4=" + st.at(4); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c5; pal: demoRoot.pal
                title: "05 · Outlined"
                note: "Quasar QField · Outlined → outlined 描边型 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c5=" + "ol=" + (fd5.outlined)
                Column { width: parent.width; spacing: 8
                    NovaField {
                        id: fd5
                        label: "字段"
                        hint: "提示"
                        width: 240
                        outlined: st.at(5)===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(5) }
                        NovaChip { text: "c5=" + st.at(5); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c6; pal: demoRoot.pal
                title: "06 · Standout"
                note: "Quasar QField · Standout → standout 突出型 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c6=" + "sd=" + (fd6.standout)
                Column { width: parent.width; spacing: 8
                    NovaField {
                        id: fd6
                        label: "字段"
                        hint: "提示"
                        width: 240
                        standout: st.at(6)===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(6) }
                        NovaChip { text: "c6=" + st.at(6); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c7; pal: demoRoot.pal
                title: "07 · Borderless"
                note: "Quasar QField · Borderless → borderless 无边框 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c7=" + "bl=" + (fd7.borderless)
                Column { width: parent.width; spacing: 8
                    NovaField {
                        id: fd7
                        label: "字段"
                        hint: "提示"
                        width: 240
                        borderless: st.at(7)===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(7) }
                        NovaChip { text: "c7=" + st.at(7); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c8; pal: demoRoot.pal
                title: "08 · Rounded design"
                note: "Quasar QField · Rounded design → rounded 圆角设计 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c8=" + "rd=" + (fd8.rounded)
                Column { width: parent.width; spacing: 8
                    NovaField {
                        id: fd8
                        label: "字段"
                        hint: "提示"
                        width: 240
                        rounded: st.at(8)===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(8) }
                        NovaChip { text: "c8=" + st.at(8); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c9; pal: demoRoot.pal
                title: "09 · Square borders"
                note: "Quasar QField · Square borders → square 方角边框 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c9=" + "sq=" + (fd9.square)
                Column { width: parent.width; spacing: 8
                    NovaField {
                        id: fd9
                        label: "字段"
                        hint: "提示"
                        width: 240
                        square: st.at(9)===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(9) }
                        NovaChip { text: "c9=" + st.at(9); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c10; pal: demoRoot.pal
                title: "10 · Force dark mode"
                note: "Quasar QField · Force dark mode → forceDark 强制暗色档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c10=" + "fd=" + (fd10.forceDark)
                Column { width: parent.width; spacing: 8
                    NovaField {
                        id: fd10
                        label: "字段"
                        hint: "提示"
                        width: 240
                        forceDark: ['','dark','light'][st.at(10)]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(10) }
                        NovaChip { text: "c10=" + st.at(10); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c11; pal: demoRoot.pal
                title: "11 · Clearable"
                note: "Quasar QField · Clearable → clearable 可清空 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c11=" + "cl=" + (fd11.clearable)
                Column { width: parent.width; spacing: 8
                    NovaField {
                        id: fd11
                        label: "字段"
                        hint: "提示"
                        width: 240
                        clearable: st.at(11)===1
                        onCleared: st.hit()
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(11) }
                        NovaChip { text: "c11=" + st.at(11); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c12; pal: demoRoot.pal
                title: "12 · Control types"
                note: "Quasar QField · Control types → customControlH 控件类型三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c12=" + "ch=" + (fd12.customControlH)
                Column { width: parent.width; spacing: 8
                    NovaField {
                        id: fd12
                        label: "字段"
                        hint: "提示"
                        width: 240
                        customControlH: [0,32,44][st.at(12)]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(12) }
                        NovaChip { text: "c12=" + st.at(12); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c13; pal: demoRoot.pal
                title: "13 · Prefix and suffix"
                note: "Quasar QField · Prefix and suffix → prefix/suffix 前后缀三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c13=" + "pf=" + (fd13.prefix)
                Column { width: parent.width; spacing: 8
                    NovaField {
                        id: fd13
                        label: "字段"
                        hint: "提示"
                        width: 240
                        prefix: ['','¥','#'][st.at(13)]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(13) }
                        NovaChip { text: "c13=" + st.at(13); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c14; pal: demoRoot.pal
                title: "14 · Custom Label"
                note: "Quasar QField · Custom Label → labelSlot 自定义 Label 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c14=" + "ls=" + (fd14.labelSlot)
                Column { width: parent.width; spacing: 8
                    NovaField {
                        id: fd14
                        label: "字段"
                        hint: "提示"
                        width: 240
                        labelSlot: st.at(14)===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(14) }
                        NovaChip { text: "c14=" + st.at(14); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c15; pal: demoRoot.pal
                title: "15 · Slots with QBtn type “submit”"
                note: "Quasar QField · Slots with QBtn type “submit” → bottomSlots 提交槽等效 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c15=" + "bs=" + (fd15.bottomSlots)
                Column { width: parent.width; spacing: 8
                    NovaField {
                        id: fd15
                        label: "字段"
                        hint: "提示"
                        width: 240
                        bottomSlots: st.at(15)===1
                        onValidated: function(ok){ st.hit() }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(15) }
                        NovaChip { text: "c15=" + st.at(15); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c16; pal: demoRoot.pal
                title: "16 · Loading state"
                note: "Quasar QField · Loading state → loading 载入态 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c16=" + "ld=" + (fd16.loading)
                Column { width: parent.width; spacing: 8
                    NovaField {
                        id: fd16
                        label: "字段"
                        hint: "提示"
                        width: 240
                        loading: st.at(16)===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(16) }
                        NovaChip { text: "c16=" + st.at(16); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c17; pal: demoRoot.pal
                title: "17 · Internal validation"
                note: "Quasar QField · Internal validation → error 内部校验 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c17=" + "er=" + (fd17.error)
                Column { width: parent.width; spacing: 8
                    NovaField {
                        id: fd17
                        label: "字段"
                        hint: "提示"
                        width: 240
                        error: st.at(17)===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(17) }
                        NovaChip { text: "c17=" + st.at(17); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c18; pal: demoRoot.pal
                title: "18 · External validation"
                note: "Quasar QField · External validation → errorMessage 外部校验 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c18=" + "em=" + (fd18.errorMessage)
                Column { width: parent.width; spacing: 8
                    NovaField {
                        id: fd18
                        label: "字段"
                        hint: "提示"
                        width: 240
                        errorMessage: ['','必填','格式错'][st.at(18)]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(18) }
                        NovaChip { text: "c18=" + st.at(18); dense: true; outlined: true }
                    }
                }
            }

        }
    }
}
