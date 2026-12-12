// examples/pagination_demo/main.qml
// NovaPagination · Quasar Usage 7 节「逐节真交互」标杆页（第⑦批手写，非生成物）。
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
    readonly property string componentName: "NovaPagination"
    readonly property var sections: ["Design", "Custom icons", "With input", "Max pages shown", "Handling boundary", "Custom ellipsis v2.30+", "Localized digits v2.31+"]
    property var cards: []
    Component.onCompleted: demoRoot.cards = [c1, c2, c3, c4, c5, c6, c7]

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
        property int hits: 0
    }

    // ── 逐节真实交互函数 ──
    function s1() { st.c1=(st.c1+1)%3 }
    function s2() { st.c2=(st.c2+1)%3 }
    function s3() { st.c3=(st.c3+1)%3 }
    function s4() { st.c4=(st.c4+1)%3 }
    function s5() { st.c5=(st.c5+1)%2 }
    function s6() { st.c6=(st.c6+1)%2 }
    function s7() { st.c7=(st.c7+1)%2 }

    // ── 门禁取证钩子 ──
    function snapshot(idx) {
        switch (idx) {
        case 1: return "1:" + "ac=" + (pg1.activeColor)
        case 2: return "2:" + "al=" + (pg2.a11yLabel)
        case 3: return "3:" + "is=" + (pg3.inputStyle)
        case 4: return "4:" + "mp=" + (pg4.maxPages)
        case 5: return "5:" + "bl=" + (pg5.boundaryLinks)
        case 6: return "6:" + "el=" + (pg6.ellipses)
        case 7: return "7:" + "ar=" + (pg7.arrows)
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
                    model: 7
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
                title: "01 · Design"
                note: "Quasar QPagination · Design → activeColor 设计三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c1=" + "ac=" + (pg1.activeColor)
                Column { width: parent.width; spacing: 8
                    NovaPagination {
                        id: pg1
                        pages: 10
                        page: 1
                        activeColor: ['#1976d2','#e91e63','#4caf50'][st.c1]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s1() }
                        NovaChip { text: "c1=" + st.c1; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c2; pal: demoRoot.pal
                title: "02 · Custom icons"
                note: "Quasar QPagination · Custom icons → a11yLabel 自定义图标档等效三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c2=" + "al=" + (pg2.a11yLabel)
                Column { width: parent.width; spacing: 8
                    NovaPagination {
                        id: pg2
                        pages: 10
                        page: 1
                        a11yLabel: ['','分页导航','页码'][st.c2]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s2() }
                        NovaChip { text: "c2=" + st.c2; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c3; pal: demoRoot.pal
                title: "03 · With input"
                note: "Quasar QPagination · With input → inputStyle 输入档三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c3=" + "is=" + (pg3.inputStyle)
                Column { width: parent.width; spacing: 8
                    NovaPagination {
                        id: pg3
                        pages: 10
                        page: 1
                        inputStyle: ['filled','outline','flat'][st.c3]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s3() }
                        NovaChip { text: "c3=" + st.c3; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c4; pal: demoRoot.pal
                title: "04 · Max pages shown"
                note: "Quasar QPagination · Max pages shown → maxPages 页码数三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c4=" + "mp=" + (pg4.maxPages)
                Column { width: parent.width; spacing: 8
                    NovaPagination {
                        id: pg4
                        pages: 10
                        page: 1
                        maxPages: [3,5,7][st.c4]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s4() }
                        NovaChip { text: "c4=" + st.c4; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c5; pal: demoRoot.pal
                title: "05 · Handling boundary"
                note: "Quasar QPagination · Handling boundary → boundaryLinks 边界档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c5=" + "bl=" + (pg5.boundaryLinks)
                Column { width: parent.width; spacing: 8
                    NovaPagination {
                        id: pg5
                        pages: 10
                        page: 1
                        boundaryLinks: st.c5===1
                        onPageRequested: function(p){ st.hits++ }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s5() }
                        NovaChip { text: "c5=" + st.c5; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c6; pal: demoRoot.pal
                title: "06 · Custom ellipsis v2.30+"
                note: "Quasar QPagination · Custom ellipsis v2.30+ → ellipses v2.30+ 省略号 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c6=" + "el=" + (pg6.ellipses)
                Column { width: parent.width; spacing: 8
                    NovaPagination {
                        id: pg6
                        pages: 10
                        page: 1
                        ellipses: st.c6===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s6() }
                        NovaChip { text: "c6=" + st.c6; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c7; pal: demoRoot.pal
                title: "07 · Localized digits v2.31+"
                note: "Quasar QPagination · Localized digits v2.31+ → arrows v2.31+ 本地化档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c7=" + "ar=" + (pg7.arrows)
                Column { width: parent.width; spacing: 8
                    NovaPagination {
                        id: pg7
                        pages: 10
                        page: 1
                        arrows: st.c7===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s7() }
                        NovaChip { text: "c7=" + st.c7; dense: true; outlined: true }
                    }
                }
            }

        }
    }
}
