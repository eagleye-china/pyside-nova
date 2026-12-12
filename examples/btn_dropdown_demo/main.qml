// examples/btn_dropdown_demo/main.qml
// NovaBtnDropdown · Quasar Usage 5 节「逐节真交互」标杆页（第⑤批手写，非生成物）。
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
    readonly property string componentName: "NovaBtnDropdown"
    readonly property var sections: ["Basic", "Split", "Hover v2.26+", "Customization and slots", "Other"]
    property var cards: []
    Component.onCompleted: demoRoot.cards = [c1, c2, c3, c4, c5]

    // ── 交互状态模型（每节一个切档位；snapshot 读回保证前≠后）──
    QtObject {
        id: st
        property int c1: 0
        property int c2: 0
        property int c3: 0
        property int c4: 0
        property int c5: 0
        property int hits: 0
    }

    // ── 逐节真实交互函数 ──
    function s1() { st.c1=(st.c1+1)%3 }
    function s2() { st.c2=(st.c2+1)%2 }
    function s3() { st.c3=(st.c3+1)%2 }
    function s4() { st.c4=(st.c4+1)%3 }
    function s5() { st.c5=(st.c5+1)%2 }

    // ── 门禁取证钩子 ──
    function snapshot(idx) {
        switch (idx) {
        case 1: return "1:" + "lb=" + (bd1.label)
        case 2: return "2:" + "sp=" + (bd2.split)
        case 3: return "3:" + "hv=" + (bd3.hover)
        case 4: return "4:" + "vr=" + (bd4.variant)
        case 5: return "5:" + "ps=" + (bd5.persistent)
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
                    model: 5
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
                note: "Quasar QBtnDropdown · Basic → label 三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c1=" + "lb=" + (bd1.label)
                Column { width: parent.width; spacing: 8
                    NovaBtnDropdown {
                        id: bd1
                        label: ['下拉菜单','操作','更多'][st.c1]
                        onUpdateModelValue: function(v){ bd1.modelValue = v; st.hits++ }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s1() }
                        NovaChip { text: "c1=" + st.c1; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c2; pal: demoRoot.pal
                title: "02 · Split"
                note: "Quasar QBtnDropdown · Split → split 分离按钮 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c2=" + "sp=" + (bd2.split)
                Column { width: parent.width; spacing: 8
                    NovaBtnDropdown {
                        id: bd2
                        label: '下拉'
                        split: st.c2===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s2() }
                        NovaChip { text: "c2=" + st.c2; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c3; pal: demoRoot.pal
                title: "03 · Hover v2.26+"
                note: "Quasar QBtnDropdown · Hover v2.26+ → hover v2.26+ 能力位 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c3=" + "hv=" + (bd3.hover)
                Column { width: parent.width; spacing: 8
                    NovaBtnDropdown {
                        id: bd3
                        label: '下拉'
                        hover: st.c3===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s3() }
                        NovaChip { text: "c3=" + st.c3; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c4; pal: demoRoot.pal
                title: "04 · Customization and slots"
                note: "Quasar QBtnDropdown · Customization and slots → variant 定制档三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c4=" + "vr=" + (bd4.variant)
                Column { width: parent.width; spacing: 8
                    NovaBtnDropdown {
                        id: bd4
                        label: '下拉'
                        variant: ['filled','outline','flat'][st.c4]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s4() }
                        NovaChip { text: "c4=" + st.c4; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c5; pal: demoRoot.pal
                title: "05 · Other"
                note: "Quasar QBtnDropdown · Other → persistent 其他选项 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c5=" + "ps=" + (bd5.persistent)
                Column { width: parent.width; spacing: 8
                    NovaBtnDropdown {
                        id: bd5
                        label: '下拉'
                        persistent: st.c5===1
                        onBeforeShow: st.hits++
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s5() }
                        NovaChip { text: "c5=" + st.c5; dense: true; outlined: true }
                    }
                }
            }

        }
    }
}
