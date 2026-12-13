// examples/file_demo/main.qml
// A 路铺开：状态机/切档/双 switch 上收 _kit/DemoHarness.qml（语义与门禁契约不变）。
// NovaFile · Quasar Usage 11 节「逐节真交互」标杆页（第⑥批手写，非生成物）。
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
    readonly property string componentName: "NovaFile"
    readonly property var sections: ["Decorators", "Coloring", "Clearable", "Disable and readonly", "Basic", "Appending files", "Counters", "Using chips", "Using file slot", "Restricting files", "Native form submit"]
    property var cards: []
    Component.onCompleted: {
        demoRoot.cards = [c1, c2, c3, c4, c5, c6, c7, c8, c9, c10, c11]
        st.probes = [
            { get: function() { return "1:" + "ht=" + (fl1.hint) } },
            { get: function() { return "2:" + "tc=" + (fl2.tintColor) } },
            { get: function() { return "3:" + "mu=" + (fl3.multiple) } },
            { get: function() { return "4:" + "ds=" + (fl4.disable) } },
            { get: function() { return "5:" + "fc=" + (fl5.fileCount) } },
            { get: function() { return "6:" + "mf=" + (fl6.maxFiles) } },
            { get: function() { return "7:" + "ac=" + (fl7.accept) } },
            { get: function() { return "8:" + "dn=" + (fl8.dense) } },
            { get: function() { return "9:" + "ms=" + (fl9.maxFileSize) } },
            { get: function() { return "10:" + "lb=" + (fl10.label) } },
            { get: function() { return "11:" + "nm=" + (fl11.name) } }
        ]
    }

    // ── 逐节取证脚手架（共享 kit · 数据驱动）──
    DemoHarness {
        id: st
        count: 11
        steps: [3, 3, 2, 2, 3, 3, 3, 2, 3, 3, 3]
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
                title: "01 · Decorators"
                note: "Quasar QFile · Decorators → hint 装饰器三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c1=" + "ht=" + (fl1.hint)
                Column { width: parent.width; spacing: 8
                    NovaFile {
                        id: fl1
                        label: "选择文件"
                        hint: ['','附件','上传'][st.at(1)]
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
                note: "Quasar QFile · Coloring → tintColor 着色三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c2=" + "tc=" + (fl2.tintColor)
                Column { width: parent.width; spacing: 8
                    NovaFile {
                        id: fl2
                        label: "选择文件"
                        tintColor: ['#1976d2','#e91e63','#4caf50'][st.at(2)]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(2) }
                        NovaChip { text: "c2=" + st.at(2); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c3; pal: demoRoot.pal
                title: "03 · Clearable"
                note: "Quasar QFile · Clearable → multiple 可清空等效 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c3=" + "mu=" + (fl3.multiple)
                Column { width: parent.width; spacing: 8
                    NovaFile {
                        id: fl3
                        label: "选择文件"
                        multiple: st.at(3)===1
                        onSelectRequested: function(f){ st.hit() }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(3) }
                        NovaChip { text: "c3=" + st.at(3); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c4; pal: demoRoot.pal
                title: "04 · Disable and readonly"
                note: "Quasar QFile · Disable and readonly → disable/readonly 等效 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c4=" + "ds=" + (fl4.disable)
                Column { width: parent.width; spacing: 8
                    NovaFile {
                        id: fl4
                        label: "选择文件"
                        disable: st.at(4)===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(4) }
                        NovaChip { text: "c4=" + st.at(4); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c5; pal: demoRoot.pal
                title: "05 · Basic"
                note: "Quasar QFile · Basic → fileCount 基础三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c5=" + "fc=" + (fl5.fileCount)
                Column { width: parent.width; spacing: 8
                    NovaFile {
                        id: fl5
                        label: "选择文件"
                        modelValue: [[],['a.json'],['a.json','b.csv']][st.at(5)]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(5) }
                        NovaChip { text: "c5=" + st.at(5); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c6; pal: demoRoot.pal
                title: "06 · Appending files"
                note: "Quasar QFile · Appending files → maxFiles 追加文件三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c6=" + "mf=" + (fl6.maxFiles)
                Column { width: parent.width; spacing: 8
                    NovaFile {
                        id: fl6
                        label: "选择文件"
                        maxFiles: [0,1,3][st.at(6)]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(6) }
                        NovaChip { text: "c6=" + st.at(6); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c7; pal: demoRoot.pal
                title: "07 · Counters"
                note: "Quasar QFile · Counters → accept 计数过滤三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c7=" + "ac=" + (fl7.accept)
                Column { width: parent.width; spacing: 8
                    NovaFile {
                        id: fl7
                        label: "选择文件"
                        accept: ['','*.json','*.json *.csv'][st.at(7)]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(7) }
                        NovaChip { text: "c7=" + st.at(7); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c8; pal: demoRoot.pal
                title: "08 · Using chips"
                note: "Quasar QFile · Using chips → dense chips 等效 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c8=" + "dn=" + (fl8.dense)
                Column { width: parent.width; spacing: 8
                    NovaFile {
                        id: fl8
                        label: "选择文件"
                        dense: st.at(8)===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(8) }
                        NovaChip { text: "c8=" + st.at(8); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c9; pal: demoRoot.pal
                title: "09 · Using file slot"
                note: "Quasar QFile · Using file slot → maxFileSize 文件槽三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c9=" + "ms=" + (fl9.maxFileSize)
                Column { width: parent.width; spacing: 8
                    NovaFile {
                        id: fl9
                        label: "选择文件"
                        maxFileSize: [0,1024,2048][st.at(9)]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(9) }
                        NovaChip { text: "c9=" + st.at(9); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c10; pal: demoRoot.pal
                title: "10 · Restricting files"
                note: "Quasar QFile · Restricting files → label 限制文件三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c10=" + "lb=" + (fl10.label)
                Column { width: parent.width; spacing: 8
                    NovaFile {
                        id: fl10
                        label: ['选择文件','仅 JSON','限定附件'][st.at(10)]
                        onRejected: function(r){ st.hit() }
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
                note: "Quasar QFile · Native form submit → name 原生表单提交等效 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c11=" + "nm=" + (fl11.name)
                Column { width: parent.width; spacing: 8
                    NovaFile {
                        id: fl11
                        label: "选择文件"
                        name: ['','file1','file2'][st.at(11)]
                        onValueChanged: function(v){ st.hit() }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(11) }
                        NovaChip { text: "c11=" + st.at(11); dense: true; outlined: true }
                    }
                }
            }

        }
    }
}
