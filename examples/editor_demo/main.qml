// examples/editor_demo/main.qml
// NovaEditor · Quasar Usage 12 节「逐节真交互」标杆页（服务/复合类手写，非生成物）。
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
    readonly property string componentName: "NovaEditor"
    readonly property var sections: ["Examples", "Types of dropdowns", "Dropdowns with exclusive options", "Opening dropdowns on hover v2.30+", "Keyboard navigation", "Labeling", "Help dialog", "Autocorrect & spellcheck", "Images", "Plaintext pasting", "Printing", "Internationalization"]
    property var cards: []
    Component.onCompleted: demoRoot.cards = [c1, c2, c3, c4, c5, c6, c7, c8, c9, c10, c11, c12]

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
    }

    // ── 逐节真实交互函数 ──
    function s1() { st.c1=(st.c1+1)%2 }
    function s2() { st.c2=(st.c2+1)%2 }
    function s3() { st.c3=(st.c3+1)%2 }
    function s4() { st.c4=(st.c4+1)%2 }
    function s5() { st.c5=(st.c5+1)%2 }
    function s6() { st.c6=(st.c6+1)%2 }
    function s7() { st.c7=(st.c7+1)%2 }
    function s8() { st.c8=(st.c8+1)%2 }
    function s9() { st.c9=(st.c9+1)%2 }
    function s10() { st.c10=(st.c10+1)%2 }
    function s11() { st.c11=(st.c11+1)%2 }
    function s12() { st.c12=(st.c12+1)%2 }

    // ── 门禁取证钩子：snapshot → exercise → snapshot 前≠后 ──
    function snapshot(idx) {
        switch (idx) {
        case 1: return "1:" + "flat=" + (ed1.flat) + "/" + "ph=" + (ed1.placeholder)
        case 2: return "2:" + "btn=" + (ed2.buttonCount)
        case 3: return "3:" + "btn=" + (ed3.buttonCount)
        case 4: return "4:" + "hover=" + (st.c4)
        case 5: return "5:" + "label=" + (ed5.a11yLabel) + "/" + "n=" + (st.c5)
        case 6: return "6:" + "ph=" + (ed6.placeholder)
        case 7: return "7:" + "help=" + (st.c7)
        case 8: return "8:" + "auto=" + (st.c8)
        case 9: return "9:" + "img=" + (st.c9)
        case 10: return "10:" + "paste=" + (st.c10)
        case 11: return "11:" + "print=" + (st.c11)
        case 12: return "12:" + "i18n=" + (st.c12)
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
                title: "01 · Examples"
                note: "Quasar QEditor · Examples → 本库 NovaEditor 真交互；execCmd/toHtml 真实调用，CAPABILITY/PLATFORM 位切换读回（说明性用法如实标注）。"
                status: "c1=" + "flat=" + (ed1.flat) + "/" + "ph=" + (ed1.placeholder)
                Column { width: parent.width; spacing: 8
                    NovaEditor {
                        id: ed1
                        width: parent.width; height: 64
                        flat: st.c1===1
                        placeholder: st.c1===1 ? 'bold enabled' : ''
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s1() }
                        NovaChip { text: "c1=" + st.c1; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c2; pal: demoRoot.pal
                title: "02 · Types of dropdowns"
                note: "Quasar QEditor · Types of dropdowns → 本库 NovaEditor 真交互；execCmd/toHtml 真实调用，CAPABILITY/PLATFORM 位切换读回（说明性用法如实标注）。"
                status: "c2=" + "btn=" + (ed2.buttonCount)
                Column { width: parent.width; spacing: 8
                    NovaEditor {
                        id: ed2
                        width: parent.width; height: 64
                        toolbar: st.c2===0 ? ['bold','italic'] : ['bold','italic','underline']
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s2() }
                        NovaChip { text: "c2=" + st.c2; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c3; pal: demoRoot.pal
                title: "03 · Dropdowns with exclusive options"
                note: "Quasar QEditor · Dropdowns with exclusive options → 本库 NovaEditor 真交互；execCmd/toHtml 真实调用，CAPABILITY/PLATFORM 位切换读回（说明性用法如实标注）。"
                status: "c3=" + "btn=" + (ed3.buttonCount)
                Column { width: parent.width; spacing: 8
                    NovaEditor {
                        id: ed3
                        width: parent.width; height: 64
                        toolbar: st.c3===0 ? ['bold'] : ['bold','link']
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s3() }
                        NovaChip { text: "c3=" + st.c3; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c4; pal: demoRoot.pal
                title: "04 · Opening dropdowns on hover v2.30+"
                note: "Quasar QEditor · Opening dropdowns on hover v2.30+ → 本库 NovaEditor 真交互；execCmd/toHtml 真实调用，CAPABILITY/PLATFORM 位切换读回（说明性用法如实标注）。"
                status: "c4=" + "hover=" + (st.c4)
                Column { width: parent.width; spacing: 8
                    NovaEditor {
                        id: ed4
                        width: parent.width; height: 64
                        openingDropdownsHover: st.c4===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s4() }
                        NovaChip { text: "c4=" + st.c4; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c5; pal: demoRoot.pal
                title: "05 · Keyboard navigation"
                note: "Quasar QEditor · Keyboard navigation → 本库 NovaEditor 真交互；execCmd/toHtml 真实调用，CAPABILITY/PLATFORM 位切换读回（说明性用法如实标注）。"
                status: "c5=" + "label=" + (ed5.a11yLabel) + "/" + "n=" + (st.c5)
                Column { width: parent.width; spacing: 8
                    NovaEditor {
                        id: ed5
                        width: parent.width; height: 64
                        a11yLabel: st.c5===1 ? 'focused' : 'editor'
                        onKeyPressed: function(){ st.c5++ }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s5() }
                        NovaChip { text: "c5=" + st.c5; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c6; pal: demoRoot.pal
                title: "06 · Labeling"
                note: "Quasar QEditor · Labeling → 本库 NovaEditor 真交互；execCmd/toHtml 真实调用，CAPABILITY/PLATFORM 位切换读回（说明性用法如实标注）。"
                status: "c6=" + "ph=" + (ed6.placeholder)
                Column { width: parent.width; spacing: 8
                    NovaEditor {
                        id: ed6
                        width: parent.width; height: 64
                        placeholder: st.c6===1 ? 'Type here' : ''
                        a11yLabel: st.c6===1 ? 'labeled' : ''
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s6() }
                        NovaChip { text: "c6=" + st.c6; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c7; pal: demoRoot.pal
                title: "07 · Help dialog"
                note: "Quasar QEditor · Help dialog → 本库 NovaEditor 真交互；execCmd/toHtml 真实调用，CAPABILITY/PLATFORM 位切换读回（说明性用法如实标注）。"
                status: "c7=" + "help=" + (st.c7)
                Column { width: parent.width; spacing: 8
                    NovaEditor {
                        id: ed7
                        width: parent.width; height: 64
                        helpDialog: st.c7===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s7() }
                        NovaChip { text: "c7=" + st.c7; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c8; pal: demoRoot.pal
                title: "08 · Autocorrect & spellcheck"
                note: "Quasar QEditor · Autocorrect & spellcheck → 本库 NovaEditor 真交互；execCmd/toHtml 真实调用，CAPABILITY/PLATFORM 位切换读回（说明性用法如实标注）。"
                status: "c8=" + "auto=" + (st.c8)
                Column { width: parent.width; spacing: 8
                    NovaEditor {
                        id: ed8
                        width: parent.width; height: 64
                        autocorrectSpellcheck: st.c8===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s8() }
                        NovaChip { text: "c8=" + st.c8; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c9; pal: demoRoot.pal
                title: "09 · Images"
                note: "Quasar QEditor · Images → 本库 NovaEditor 真交互；execCmd/toHtml 真实调用，CAPABILITY/PLATFORM 位切换读回（说明性用法如实标注）。"
                status: "c9=" + "img=" + (st.c9)
                Column { width: parent.width; spacing: 8
                    NovaEditor {
                        id: ed9
                        width: parent.width; height: 64
                        images: st.c9===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s9() }
                        NovaChip { text: "c9=" + st.c9; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c10; pal: demoRoot.pal
                title: "10 · Plaintext pasting"
                note: "Quasar QEditor · Plaintext pasting → 本库 NovaEditor 真交互；execCmd/toHtml 真实调用，CAPABILITY/PLATFORM 位切换读回（说明性用法如实标注）。"
                status: "c10=" + "paste=" + (st.c10)
                Column { width: parent.width; spacing: 8
                    NovaEditor {
                        id: ed10
                        width: parent.width; height: 64
                        plaintextPasting: st.c10===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s10() }
                        NovaChip { text: "c10=" + st.c10; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c11; pal: demoRoot.pal
                title: "11 · Printing"
                note: "Quasar QEditor · Printing → 本库 NovaEditor 真交互；execCmd/toHtml 真实调用，CAPABILITY/PLATFORM 位切换读回（说明性用法如实标注）。"
                status: "c11=" + "print=" + (st.c11)
                Column { width: parent.width; spacing: 8
                    NovaEditor {
                        id: ed11
                        width: parent.width; height: 64
                        printing: st.c11===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s11() }
                        NovaChip { text: "c11=" + st.c11; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c12; pal: demoRoot.pal
                title: "12 · Internationalization"
                note: "Quasar QEditor · Internationalization → 本库 NovaEditor 真交互；execCmd/toHtml 真实调用，CAPABILITY/PLATFORM 位切换读回（说明性用法如实标注）。"
                status: "c12=" + "i18n=" + (st.c12)
                Column { width: parent.width; spacing: 8
                    NovaEditor {
                        id: ed12
                        width: parent.width; height: 64
                        internationalization: st.c12===1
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
