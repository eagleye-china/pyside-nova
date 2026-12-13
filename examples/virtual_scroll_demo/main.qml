// examples/virtual_scroll_demo/main.qml
// A 路铺开：状态机/切档/双 switch 上收 _kit/DemoHarness.qml（语义与门禁契约不变）。
// NovaVirtualScroll · Quasar Usage 8 节「逐节真交互」标杆页（第④批续批手写，非生成物）。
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
    readonly property string componentName: "NovaVirtualScroll"
    readonly property var sections: ["Basic", "Horizontal", "Different templates", "Table type", "Scroll target", "Scroll to position", "Sync and async", "Utility classes"]
    property var cards: []
    Component.onCompleted: {
        demoRoot.cards = [c1, c2, c3, c4, c5, c6, c7, c8]
        st.probes = [
            { get: function() { return "1:" + "is=" + (vs1.itemSize) } },
            { get: function() { return "2:" + "hv=" + (vs2.horizontalVariant) } },
            { get: function() { return "3:" + "t=" + (vs3.templates) } },
            { get: function() { return "4:" + "tt=" + (vs4.tableType) } },
            { get: function() { return "5:" + "is=" + (vs5.itemSize) } },
            { get: function() { return "6:" + "n=" + (st.at(6)) } },
            { get: function() { return "7:" + "sa=" + (vs7.syncAsync) } },
            { get: function() { return "8:" + "uc=" + (vs8.utilityClasses) } }
        ]
        st.effects = [
            null,
            null,
            null,
            null,
            null,
            function() { vs6.scrollToIndex(st.at(6)*2) },
            null,
            null
        ]
    }

    // ── 逐节取证脚手架（共享 kit · 数据驱动）──
    DemoHarness {
        id: st
        count: 8
        steps: [3, 2, 2, 3, 3, 3, 2, 2]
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
                    model: 8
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
                note: "Quasar QVirtualScroll · Basic → itemSize 行高三档切换读回（真实 ListView 虚拟化）。"
                status: "c1=" + "is=" + (vs1.itemSize)
                Column { width: parent.width; spacing: 8
                    NovaVirtualScroll {
                        id: vs1
                        width: parent.width; height: 56
                        itemSize: [48,64,80][st.at(1)]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(1) }
                        NovaChip { text: "c1=" + st.at(1); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c2; pal: demoRoot.pal
                title: "02 · Horizontal"
                note: "Quasar QVirtualScroll · Horizontal → horizontalVariant 方向档切换读回。"
                status: "c2=" + "hv=" + (vs2.horizontalVariant)
                Column { width: parent.width; spacing: 8
                    NovaVirtualScroll {
                        id: vs2
                        width: parent.width; height: 56
                        horizontalVariant: st.at(2)===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(2) }
                        NovaChip { text: "c2=" + st.at(2); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c3; pal: demoRoot.pal
                title: "03 · Different templates"
                note: "Quasar QVirtualScroll · Different templates → templates 能力位切换读回。"
                status: "c3=" + "t=" + (vs3.templates)
                Column { width: parent.width; spacing: 8
                    NovaVirtualScroll {
                        id: vs3
                        width: parent.width; height: 56
                        templates: st.at(3)===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(3) }
                        NovaChip { text: "c3=" + st.at(3); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c4; pal: demoRoot.pal
                title: "04 · Table type"
                note: "Quasar QVirtualScroll · Table type → tableType 三档切换读回。"
                status: "c4=" + "tt=" + (vs4.tableType)
                Column { width: parent.width; spacing: 8
                    NovaVirtualScroll {
                        id: vs4
                        width: parent.width; height: 56
                        tableType: ['','table','grid'][st.at(4)]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(4) }
                        NovaChip { text: "c4=" + st.at(4); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c5; pal: demoRoot.pal
                title: "05 · Scroll target"
                note: "Quasar QVirtualScroll · Scroll target → 以 itemSize/contentHeight 档位等效读回（滚动目标为宿主集成语义，如实标注）。"
                status: "c5=" + "is=" + (vs5.itemSize)
                Column { width: parent.width; spacing: 8
                    NovaVirtualScroll {
                        id: vs5
                        width: parent.width; height: 56
                        itemSize: [48,56,72][st.at(5)]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(5) }
                        NovaChip { text: "c5=" + st.at(5); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c6; pal: demoRoot.pal
                title: "06 · Scroll to position"
                note: "Quasar QVirtualScroll · Scroll to position → scrollToIndex 真调用 + 状态位读回。"
                status: "c6=" + "n=" + (st.at(6))
                Column { width: parent.width; spacing: 8
                    NovaVirtualScroll {
                        id: vs6
                        width: parent.width; height: 56
                        itemSize: 48
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(6) }
                        NovaChip { text: "c6=" + st.at(6); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c7; pal: demoRoot.pal
                title: "07 · Sync and async"
                note: "Quasar QVirtualScroll · Sync and async → syncAsync 文档层状态位切换读回（异步加载 Qt 无 1:1，如实标注）。"
                status: "c7=" + "sa=" + (vs7.syncAsync)
                Column { width: parent.width; spacing: 8
                    NovaVirtualScroll {
                        id: vs7
                        width: parent.width; height: 56
                        syncAsync: st.at(7)===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(7) }
                        NovaChip { text: "c7=" + st.at(7); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c8; pal: demoRoot.pal
                title: "08 · Utility classes"
                note: "Quasar QVirtualScroll · Utility classes → utilityClasses 文档层状态位切换读回（CSS 类 Qt 无 1:1）。"
                status: "c8=" + "uc=" + (vs8.utilityClasses)
                Column { width: parent.width; spacing: 8
                    NovaVirtualScroll {
                        id: vs8
                        width: parent.width; height: 56
                        utilityClasses: st.at(8)===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(8) }
                        NovaChip { text: "c8=" + st.at(8); dense: true; outlined: true }
                    }
                }
            }

        }
    }
}
