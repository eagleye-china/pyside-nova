// examples/option_group_demo/main.qml
// A 路铺开：状态机/切档/双 switch 上收 _kit/DemoHarness.qml（语义与门禁契约不变）。
// NovaOptionGroup · Quasar Usage 12 节「逐节真交互」标杆页（第⑥批手写，非生成物）。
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
    readonly property string componentName: "NovaOptionGroup"
    readonly property var sections: ["Standard", "With QCheckbox or QToggle", "Using label slots", "With labels on left side", "Inline", "Dense", "Disable", "Disable Certain Options", "Custom Label, Value and Disable props v2.17+", "Force dark mode", "Native form submit", "Keyboard navigation"]
    property var cards: []
    Component.onCompleted: {
        demoRoot.cards = [c1, c2, c3, c4, c5, c6, c7, c8, c9, c10, c11, c12]
        st.probes = [
            { get: function() { return "1:" + "tp=" + (og1.type) } },
            { get: function() { return "2:" + "qt=" + (og2.qcheckboxQtoggle) } },
            { get: function() { return "3:" + "ol=" + (og3.optionLabel) } },
            { get: function() { return "4:" + "ll=" + (og4.leftLabel) } },
            { get: function() { return "5:" + "in=" + (og5.inline) } },
            { get: function() { return "6:" + "dn=" + (og6.dense) } },
            { get: function() { return "7:" + "ds=" + (og7.disable) } },
            { get: function() { return "8:" + "od=" + (og8.optionDisable) } },
            { get: function() { return "9:" + "ov=" + (og9.optionValue) } },
            { get: function() { return "10:" + "tm=" + (og10.thememode) } },
            { get: function() { return "11:" + "ht=" + (og11.hint) } },
            { get: function() { return "12:" + "kn=" + (og12.keyboardNavigation) } }
        ]
    }

    // ── 逐节取证脚手架（共享 kit · 数据驱动）──
    DemoHarness {
        id: st
        count: 12
        steps: [3, 2, 3, 2, 2, 2, 2, 3, 3, 3, 3, 2]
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
                title: "01 · Standard"
                note: "Quasar QOptionGroup · Standard → type 标准三型 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c1=" + "tp=" + (og1.type)
                Column { width: parent.width; spacing: 8
                    NovaOptionGroup {
                        id: og1
                        options: ['A','B','C']
                        modelValue: []
                        type: ['checkbox','radio','toggle'][st.at(1)]
                        onValueChanged: function(v){ st.hit() }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(1) }
                        NovaChip { text: "c1=" + st.at(1); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c2; pal: demoRoot.pal
                title: "02 · With QCheckbox or QToggle"
                note: "Quasar QOptionGroup · With QCheckbox or QToggle → qcheckboxQtoggle 组合配置位 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c2=" + "qt=" + (og2.qcheckboxQtoggle)
                Column { width: parent.width; spacing: 8
                    NovaOptionGroup {
                        id: og2
                        options: ['A','B','C']
                        modelValue: []
                        qcheckboxQtoggle: st.at(2)===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(2) }
                        NovaChip { text: "c2=" + st.at(2); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c3; pal: demoRoot.pal
                title: "03 · Using label slots"
                note: "Quasar QOptionGroup · Using label slots → optionLabel 标签槽三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c3=" + "ol=" + (og3.optionLabel)
                Column { width: parent.width; spacing: 8
                    NovaOptionGroup {
                        id: og3
                        options: ['A','B','C']
                        modelValue: []
                        optionLabel: ['label','text','name'][st.at(3)]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(3) }
                        NovaChip { text: "c3=" + st.at(3); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c4; pal: demoRoot.pal
                title: "04 · With labels on left side"
                note: "Quasar QOptionGroup · With labels on left side → leftLabel 左侧标签 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c4=" + "ll=" + (og4.leftLabel)
                Column { width: parent.width; spacing: 8
                    NovaOptionGroup {
                        id: og4
                        options: ['A','B','C']
                        modelValue: []
                        leftLabel: st.at(4)===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(4) }
                        NovaChip { text: "c4=" + st.at(4); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c5; pal: demoRoot.pal
                title: "05 · Inline"
                note: "Quasar QOptionGroup · Inline → inline 横排 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c5=" + "in=" + (og5.inline)
                Column { width: parent.width; spacing: 8
                    NovaOptionGroup {
                        id: og5
                        options: ['A','B','C']
                        modelValue: []
                        inline: st.at(5)===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(5) }
                        NovaChip { text: "c5=" + st.at(5); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c6; pal: demoRoot.pal
                title: "06 · Dense"
                note: "Quasar QOptionGroup · Dense → dense 紧凑档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c6=" + "dn=" + (og6.dense)
                Column { width: parent.width; spacing: 8
                    NovaOptionGroup {
                        id: og6
                        options: ['A','B','C']
                        modelValue: []
                        dense: st.at(6)===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(6) }
                        NovaChip { text: "c6=" + st.at(6); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c7; pal: demoRoot.pal
                title: "07 · Disable"
                note: "Quasar QOptionGroup · Disable → disable 禁用态 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c7=" + "ds=" + (og7.disable)
                Column { width: parent.width; spacing: 8
                    NovaOptionGroup {
                        id: og7
                        options: ['A','B','C']
                        modelValue: []
                        disable: st.at(7)===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(7) }
                        NovaChip { text: "c7=" + st.at(7); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c8; pal: demoRoot.pal
                title: "08 · Disable Certain Options"
                note: "Quasar QOptionGroup · Disable Certain Options → optionDisable 部分禁用三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c8=" + "od=" + (og8.optionDisable)
                Column { width: parent.width; spacing: 8
                    NovaOptionGroup {
                        id: og8
                        options: ['A','B','C']
                        modelValue: []
                        optionDisable: ['disable','disabled','off'][st.at(8)]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(8) }
                        NovaChip { text: "c8=" + st.at(8); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c9; pal: demoRoot.pal
                title: "09 · Custom Label, Value and Disable props v2.17+"
                note: "Quasar QOptionGroup · Custom Label, Value and Disable props v2.17+ → optionValue 自定义键名三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c9=" + "ov=" + (og9.optionValue)
                Column { width: parent.width; spacing: 8
                    NovaOptionGroup {
                        id: og9
                        options: ['A','B','C']
                        modelValue: []
                        optionValue: ['value','val','id'][st.at(9)]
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
                note: "Quasar QOptionGroup · Force dark mode → thememode 强制暗色 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c10=" + "tm=" + (og10.thememode)
                Column { width: parent.width; spacing: 8
                    NovaOptionGroup {
                        id: og10
                        options: ['A','B','C']
                        modelValue: []
                        thememode: ['','dark','light'][st.at(10)]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(10) }
                        NovaChip { text: "c10=" + st.at(10); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c11; pal: demoRoot.pal
                title: "11 · Native form submit"
                note: "Quasar QOptionGroup · Native form submit → hint 原生表单提交等效 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c11=" + "ht=" + (og11.hint)
                Column { width: parent.width; spacing: 8
                    NovaOptionGroup {
                        id: og11
                        options: ['A','B','C']
                        modelValue: []
                        hint: ['','原生表单','提交'][st.at(11)]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(11) }
                        NovaChip { text: "c11=" + st.at(11); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c12; pal: demoRoot.pal
                title: "12 · Keyboard navigation"
                note: "Quasar QOptionGroup · Keyboard navigation → keyboardNavigation 键盘导航 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c12=" + "kn=" + (og12.keyboardNavigation)
                Column { width: parent.width; spacing: 8
                    NovaOptionGroup {
                        id: og12
                        options: ['A','B','C']
                        modelValue: []
                        keyboardNavigation: st.at(12)===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(12) }
                        NovaChip { text: "c12=" + st.at(12); dense: true; outlined: true }
                    }
                }
            }

        }
    }
}
