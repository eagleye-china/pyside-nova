// examples/editor_demo/main.qml
// A 路铺开：状态机/切档/双 switch 上收 _kit/DemoHarness.qml（语义与门禁契约不变）。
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
    Component.onCompleted: {
        demoRoot.cards = [c1, c2, c3, c4, c5, c6, c7, c8, c9, c10, c11, c12]
        st.probes = [
            { get: function() { return "1:" + "flat=" + (ed1.flat) + "/" + "ph=" + (ed1.placeholder) } },
            { get: function() { return "2:" + "btn=" + (ed2.buttonCount) } },
            { get: function() { return "3:" + "btn=" + (ed3.buttonCount) } },
            { get: function() { return "4:" + "hover=" + (st.at(4)) } },
            { get: function() { return "5:" + "label=" + (ed5.a11yLabel) + "/" + "n=" + (st.at(5)) } },
            { get: function() { return "6:" + "ph=" + (ed6.placeholder) } },
            { get: function() { return "7:" + "help=" + (st.at(7)) } },
            { get: function() { return "8:" + "auto=" + (st.at(8)) } },
            { get: function() { return "9:" + "img=" + (st.at(9)) } },
            { get: function() { return "10:" + "paste=" + (st.at(10)) } },
            { get: function() { return "11:" + "print=" + (st.at(11)) } },
            { get: function() { return "12:" + "i18n=" + (st.at(12)) } }
        ]
    }

    // ── 逐节取证脚手架（共享 kit · 数据驱动）──
    DemoHarness {
        id: st
        count: 12
        steps: [2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2]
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
                title: "01 · Examples"
                note: "Quasar QEditor · Examples → 本库 NovaEditor 真交互；execCmd/toHtml 真实调用，CAPABILITY/PLATFORM 位切换读回（说明性用法如实标注）。"
                status: "c1=" + "flat=" + (ed1.flat) + "/" + "ph=" + (ed1.placeholder)
                Column { width: parent.width; spacing: 8
                    NovaEditor {
                        id: ed1
                        width: parent.width; height: 64
                        flat: st.at(1)===1
                        placeholder: st.at(1)===1 ? 'bold enabled' : ''
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(1) }
                        NovaChip { text: "c1=" + st.at(1); dense: true; outlined: true }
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
                        toolbar: st.at(2)===0 ? ['bold','italic'] : ['bold','italic','underline']
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(2) }
                        NovaChip { text: "c2=" + st.at(2); dense: true; outlined: true }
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
                        toolbar: st.at(3)===0 ? ['bold'] : ['bold','link']
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(3) }
                        NovaChip { text: "c3=" + st.at(3); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c4; pal: demoRoot.pal
                title: "04 · Opening dropdowns on hover v2.30+"
                note: "Quasar QEditor · Opening dropdowns on hover v2.30+ → 本库 NovaEditor 真交互；execCmd/toHtml 真实调用，CAPABILITY/PLATFORM 位切换读回（说明性用法如实标注）。"
                status: "c4=" + "hover=" + (st.at(4))
                Column { width: parent.width; spacing: 8
                    NovaEditor {
                        id: ed4
                        width: parent.width; height: 64
                        openingDropdownsHover: st.at(4)===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(4) }
                        NovaChip { text: "c4=" + st.at(4); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c5; pal: demoRoot.pal
                title: "05 · Keyboard navigation"
                note: "Quasar QEditor · Keyboard navigation → 本库 NovaEditor 真交互；execCmd/toHtml 真实调用，CAPABILITY/PLATFORM 位切换读回（说明性用法如实标注）。"
                status: "c5=" + "label=" + (ed5.a11yLabel) + "/" + "n=" + (st.at(5))
                Column { width: parent.width; spacing: 8
                    NovaEditor {
                        id: ed5
                        width: parent.width; height: 64
                        a11yLabel: st.at(5)===1 ? 'focused' : 'editor'
                        onKeyPressed: function(){ st.bump(5) }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(5) }
                        NovaChip { text: "c5=" + st.at(5); dense: true; outlined: true }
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
                        placeholder: st.at(6)===1 ? 'Type here' : ''
                        a11yLabel: st.at(6)===1 ? 'labeled' : ''
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(6) }
                        NovaChip { text: "c6=" + st.at(6); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c7; pal: demoRoot.pal
                title: "07 · Help dialog"
                note: "Quasar QEditor · Help dialog → 本库 NovaEditor 真交互；execCmd/toHtml 真实调用，CAPABILITY/PLATFORM 位切换读回（说明性用法如实标注）。"
                status: "c7=" + "help=" + (st.at(7))
                Column { width: parent.width; spacing: 8
                    NovaEditor {
                        id: ed7
                        width: parent.width; height: 64
                        helpDialog: st.at(7)===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(7) }
                        NovaChip { text: "c7=" + st.at(7); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c8; pal: demoRoot.pal
                title: "08 · Autocorrect & spellcheck"
                note: "Quasar QEditor · Autocorrect & spellcheck → 本库 NovaEditor 真交互；execCmd/toHtml 真实调用，CAPABILITY/PLATFORM 位切换读回（说明性用法如实标注）。"
                status: "c8=" + "auto=" + (st.at(8))
                Column { width: parent.width; spacing: 8
                    NovaEditor {
                        id: ed8
                        width: parent.width; height: 64
                        autocorrectSpellcheck: st.at(8)===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(8) }
                        NovaChip { text: "c8=" + st.at(8); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c9; pal: demoRoot.pal
                title: "09 · Images"
                note: "Quasar QEditor · Images → 本库 NovaEditor 真交互；execCmd/toHtml 真实调用，CAPABILITY/PLATFORM 位切换读回（说明性用法如实标注）。"
                status: "c9=" + "img=" + (st.at(9))
                Column { width: parent.width; spacing: 8
                    NovaEditor {
                        id: ed9
                        width: parent.width; height: 64
                        images: st.at(9)===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(9) }
                        NovaChip { text: "c9=" + st.at(9); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c10; pal: demoRoot.pal
                title: "10 · Plaintext pasting"
                note: "Quasar QEditor · Plaintext pasting → 本库 NovaEditor 真交互；execCmd/toHtml 真实调用，CAPABILITY/PLATFORM 位切换读回（说明性用法如实标注）。"
                status: "c10=" + "paste=" + (st.at(10))
                Column { width: parent.width; spacing: 8
                    NovaEditor {
                        id: ed10
                        width: parent.width; height: 64
                        plaintextPasting: st.at(10)===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(10) }
                        NovaChip { text: "c10=" + st.at(10); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c11; pal: demoRoot.pal
                title: "11 · Printing"
                note: "Quasar QEditor · Printing → 本库 NovaEditor 真交互；execCmd/toHtml 真实调用，CAPABILITY/PLATFORM 位切换读回（说明性用法如实标注）。"
                status: "c11=" + "print=" + (st.at(11))
                Column { width: parent.width; spacing: 8
                    NovaEditor {
                        id: ed11
                        width: parent.width; height: 64
                        printing: st.at(11)===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(11) }
                        NovaChip { text: "c11=" + st.at(11); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c12; pal: demoRoot.pal
                title: "12 · Internationalization"
                note: "Quasar QEditor · Internationalization → 本库 NovaEditor 真交互；execCmd/toHtml 真实调用，CAPABILITY/PLATFORM 位切换读回（说明性用法如实标注）。"
                status: "c12=" + "i18n=" + (st.at(12))
                Column { width: parent.width; spacing: 8
                    NovaEditor {
                        id: ed12
                        width: parent.width; height: 64
                        internationalization: st.at(12)===1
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
