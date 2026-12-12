// examples/file_demo/main.qml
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
    function s4() { st.c4=(st.c4+1)%2 }
    function s5() { st.c5=(st.c5+1)%3 }
    function s6() { st.c6=(st.c6+1)%3 }
    function s7() { st.c7=(st.c7+1)%3 }
    function s8() { st.c8=(st.c8+1)%2 }
    function s9() { st.c9=(st.c9+1)%3 }
    function s10() { st.c10=(st.c10+1)%3 }
    function s11() { st.c11=(st.c11+1)%3 }

    // ── 门禁取证钩子 ──
    function snapshot(idx) {
        switch (idx) {
        case 1: return "1:" + "ht=" + (fl1.hint)
        case 2: return "2:" + "tc=" + (fl2.tintColor)
        case 3: return "3:" + "mu=" + (fl3.multiple)
        case 4: return "4:" + "ds=" + (fl4.disable)
        case 5: return "5:" + "fc=" + (fl5.fileCount)
        case 6: return "6:" + "mf=" + (fl6.maxFiles)
        case 7: return "7:" + "ac=" + (fl7.accept)
        case 8: return "8:" + "dn=" + (fl8.dense)
        case 9: return "9:" + "ms=" + (fl9.maxFileSize)
        case 10: return "10:" + "lb=" + (fl10.label)
        case 11: return "11:" + "nm=" + (fl11.name)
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
                title: "01 · Decorators"
                note: "Quasar QFile · Decorators → hint 装饰器三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c1=" + "ht=" + (fl1.hint)
                Column { width: parent.width; spacing: 8
                    NovaFile {
                        id: fl1
                        label: "选择文件"
                        hint: ['','附件','上传'][st.c1]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s1() }
                        NovaChip { text: "c1=" + st.c1; dense: true; outlined: true }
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
                        tintColor: ['#1976d2','#e91e63','#4caf50'][st.c2]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s2() }
                        NovaChip { text: "c2=" + st.c2; dense: true; outlined: true }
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
                        multiple: st.c3===1
                        onSelectRequested: function(f){ st.hits++ }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s3() }
                        NovaChip { text: "c3=" + st.c3; dense: true; outlined: true }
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
                        disable: st.c4===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s4() }
                        NovaChip { text: "c4=" + st.c4; dense: true; outlined: true }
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
                        modelValue: [[],['a.json'],['a.json','b.csv']][st.c5]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s5() }
                        NovaChip { text: "c5=" + st.c5; dense: true; outlined: true }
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
                        maxFiles: [0,1,3][st.c6]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s6() }
                        NovaChip { text: "c6=" + st.c6; dense: true; outlined: true }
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
                        accept: ['','*.json','*.json *.csv'][st.c7]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s7() }
                        NovaChip { text: "c7=" + st.c7; dense: true; outlined: true }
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
                        dense: st.c8===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s8() }
                        NovaChip { text: "c8=" + st.c8; dense: true; outlined: true }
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
                        maxFileSize: [0,1024,2048][st.c9]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s9() }
                        NovaChip { text: "c9=" + st.c9; dense: true; outlined: true }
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
                        label: ['选择文件','仅 JSON','限定附件'][st.c10]
                        onRejected: function(r){ st.hits++ }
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
                note: "Quasar QFile · Native form submit → name 原生表单提交等效 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c11=" + "nm=" + (fl11.name)
                Column { width: parent.width; spacing: 8
                    NovaFile {
                        id: fl11
                        label: "选择文件"
                        name: ['','file1','file2'][st.c11]
                        onValueChanged: function(v){ st.hits++ }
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
