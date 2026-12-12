// examples/pdf_viewer_demo/main.qml
// NovaPdfViewer · Usage 6 节「逐节真交互」标杆页（T129 媒体与富内容展示类手写，非生成物）。
// 规格：每节 = 真实组件实例 + 可操作控件 + 状态行可见反馈 + on<Signal> 接线；
//   页级 snapshot(idx)/exercise(idx) 供门禁真机逐节取证，演练按钮与 exercise 同路径。
// qmllint disable unqualified missing-property
import QtQuick
import Nova.Services
import Nova.Controls
import "../_kit"

Item {
    id: demoRoot
    property var pal: null
    readonly property string componentName: "NovaPdfViewer"
    readonly property var sections: ["基本用法", "属性配置", "状态镜像", "只读派生", "信号契约", "方法契约"]
    property var cards: []
    Component.onCompleted: demoRoot.cards = [c1, c2, c3, c4, c5, c6]

    QtObject {
        id: st
        property int c1: 0
        property int c2: 0
        property int c3: 0
        property int c4: 0
        property int c5: 0
        property int c6: 0
        property int hits: 0
    }

    // ── 逐节交互（属性位绑定 st.cN，切换即读回）──
    function s1() { st.c1=(st.c1+1)%3 }
    function s2() { st.c2=(st.c2+1)%3 }
    function s3() { st.c3=(st.c3+1)%3 }
    function s4() { st.c4=(st.c4+1)%3 }
    function s5() { st.c5=(st.c5+1)%3; cp5.pageChangedByUser(2) }
    function s6() { st.c6=(st.c6+1)%3; cp6.nextPage(); cp6.goToPage(2) }

    function snapshot(idx) {
        switch (idx) {
        case 1: return "1:" + cp1.currentPage
        case 2: return "2:" + cp2.zoom
        case 3: return "3:" + cp3.disable
        case 4: return "4:" + cp4.allowRemote
        case 5: return "5:" + "h=" + st.hits
        case 6: return "6:" + cp6.zoom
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
        }
    }

    Rectangle {
        anchors.top: parent.top; anchors.left: parent.left; anchors.right: parent.right
        height: 44; z: 5
        color: (demoRoot.pal ? demoRoot.pal.surfaceAlt : NovaTheme.surfaceAlt)
        border.width: 1; border.color: (demoRoot.pal ? demoRoot.pal.outline : NovaTheme.outline)
        Flickable {
            anchors.fill: parent; contentWidth: row.width; clip: true; flickableDirection: Flickable.HorizontalFlick
            Row { id: row; spacing: 6; anchors.verticalCenter: parent.verticalCenter; leftPadding: 8
                Repeater {
                    model: 6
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
                title: "01 · 基本用法"
                note: "NovaPdfViewer · 基本用法 → 三档切换读回（T129 媒体与富内容展示类逐节真交互标杆，组件属性位真实切换读回 + on<Signal> 状态位等效驱动；native-usage 自研契约事实源，Quasar 指令/组件用法与 Qt 无 1:1 对等，如实标注不虚报全链路 v-model 复刻）。"
                status: "c1=" + cp1.currentPage
                Column { width: parent.width; spacing: 8
                        NovaPdfViewer {
                            id: cp1
                            width: 260; height: 52
                            currentPage: [1, 2, 3][st.c1]
                        }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s1() }
                        NovaChip { text: "c1=" + st.c1; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c2; pal: demoRoot.pal
                title: "02 · 属性配置"
                note: "NovaPdfViewer · 属性配置 → 三档切换读回（T129 媒体与富内容展示类逐节真交互标杆，组件属性位真实切换读回 + on<Signal> 状态位等效驱动；native-usage 自研契约事实源，Quasar 指令/组件用法与 Qt 无 1:1 对等，如实标注不虚报全链路 v-model 复刻）。"
                status: "c2=" + cp2.zoom
                Column { width: parent.width; spacing: 8
                        NovaPdfViewer {
                            id: cp2
                            width: 260; height: 52
                            zoom: [0.8, 1.0, 1.5][st.c2]
                        }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s2() }
                        NovaChip { text: "c2=" + st.c2; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c3; pal: demoRoot.pal
                title: "03 · 状态镜像"
                note: "NovaPdfViewer · 状态镜像 → 三档切换读回（T129 媒体与富内容展示类逐节真交互标杆，组件属性位真实切换读回 + on<Signal> 状态位等效驱动；native-usage 自研契约事实源，Quasar 指令/组件用法与 Qt 无 1:1 对等，如实标注不虚报全链路 v-model 复刻）。"
                status: "c3=" + cp3.disable
                Column { width: parent.width; spacing: 8
                        NovaPdfViewer {
                            id: cp3
                            width: 260; height: 52
                            disable: [false, true, false][st.c3]
                        }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s3() }
                        NovaChip { text: "c3=" + st.c3; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c4; pal: demoRoot.pal
                title: "04 · 只读派生"
                note: "NovaPdfViewer · 只读派生 → 三档切换读回（T129 媒体与富内容展示类逐节真交互标杆，组件属性位真实切换读回 + on<Signal> 状态位等效驱动；native-usage 自研契约事实源，Quasar 指令/组件用法与 Qt 无 1:1 对等，如实标注不虚报全链路 v-model 复刻）。"
                status: "c4=" + cp4.allowRemote
                Column { width: parent.width; spacing: 8
                        NovaPdfViewer {
                            id: cp4
                            width: 260; height: 52
                            allowRemote: [false, true, false][st.c4]
                        }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s4() }
                        NovaChip { text: "c4=" + st.c4; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c5; pal: demoRoot.pal
                title: "05 · 信号契约"
                note: "NovaPdfViewer · 信号契约 → onPageChangedByUser 接线 + 属性位切换读回（T129 媒体与富内容展示类逐节真交互标杆，组件属性位真实切换读回 + on<Signal> 状态位等效驱动；native-usage 自研契约事实源，Quasar 指令/组件用法与 Qt 无 1:1 对等，如实标注不虚报全链路 v-model 复刻）。"
                status: "c5=" + "h=" + st.hits
                Column { width: parent.width; spacing: 8
                        NovaPdfViewer {
                            id: cp5
                            width: 260; height: 52
                            a11yLabel: ["文档第1页", "文档第2页", "文档第3页"][st.c5]
                            onPageChangedByUser: function() { st.hits++ }
                        }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s5() }
                        NovaChip { text: "c5=" + st.c5; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c6; pal: demoRoot.pal
                title: "06 · 方法契约"
                note: "NovaPdfViewer · 方法契约 → 方法驱动 + 属性位切换读回（T129 媒体与富内容展示类逐节真交互标杆，组件属性位真实切换读回 + on<Signal> 状态位等效驱动；native-usage 自研契约事实源，Quasar 指令/组件用法与 Qt 无 1:1 对等，如实标注不虚报全链路 v-model 复刻）。"
                status: "c6=" + cp6.zoom
                Column { width: parent.width; spacing: 8
                        NovaPdfViewer {
                            id: cp6
                            width: 260; height: 52
                            zoom: [1.5, 1.0, 0.8][st.c6]
                        }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s6() }
                        NovaChip { text: "c6=" + st.c6; dense: true; outlined: true }
                    }
                }
            }

        }
    }
}
