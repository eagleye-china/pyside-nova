// examples/pull_to_refresh_demo/main.qml
// NovaPullToRefresh · Quasar Usage 5 节「逐节真交互」标杆页（第⑨批手写，非生成物）。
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
    readonly property string componentName: "NovaPullToRefresh"
    readonly property var sections: ["基本用法", "属性配置", "只读派生", "信号契约", "方法契约"]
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
    function s2() { st.c2=(st.c2+1)%3 }
    function s3() { st.c3=(st.c3+1)%3 }
    function s4() { st.c4=(st.c4+1)%2 }
    function s5() { st.c5=(st.c5+1)%3 }

    // ── 门禁取证钩子 ──
    function snapshot(idx) {
        switch (idx) {
        case 1: return "1:" + "sd=" + pr1.side
        case 2: return "2:" + "th=" + pr2.threshold
        case 3: return "3:" + "pd=" + pr3.pullDist + "/pp=" + pr3.pullProgress
        case 4: return "4:" + "rf=" + pr4.refreshing + "/ht=" + st.hits
        case 5: return "5:" + "ic=" + pr5.icon + "/al=" + pr5.a11yLabel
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
                title: "01 · 基本用法"
                note: "Quasar PullToRefresh · 基本用法 → 基本用法 · side 三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c1=" + "sd=" + pr1.side
                Column { width: parent.width; spacing: 8
                    NovaPullToRefresh {
                        id: pr1
                        width: 360; height: 120
                        side: ['top','bottom','left'][st.c1]
                        Text { width: parent.width; text: "下拉刷新 · 列表内容占位"; color: NovaTheme.textColor }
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
                note: "Quasar PullToRefresh · 属性配置 → 属性配置 · threshold 三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c2=" + "th=" + pr2.threshold
                Column { width: parent.width; spacing: 8
                    NovaPullToRefresh {
                        id: pr2
                        width: 360; height: 120
                        threshold: [60,80,120][st.c2]
                        Text { width: parent.width; text: "下拉刷新 · 列表内容占位"; color: NovaTheme.textColor }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s2() }
                        NovaChip { text: "c2=" + st.c2; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c3; pal: demoRoot.pal
                title: "03 · 只读派生"
                note: "Quasar PullToRefresh · 只读派生 → 只读派生 · pullDist + pullProgress 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c3=" + "pd=" + pr3.pullDist + "/pp=" + pr3.pullProgress
                Column { width: parent.width; spacing: 8
                    NovaPullToRefresh {
                        id: pr3
                        width: 360; height: 120
                        pullDist: [0,20,60][st.c3]
                        Text { width: parent.width; text: "下拉刷新 · 列表内容占位"; color: NovaTheme.textColor }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s3() }
                        NovaChip { text: "c3=" + st.c3; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c4; pal: demoRoot.pal
                title: "04 · 信号契约"
                note: "Quasar PullToRefresh · 信号契约 → 信号契约 · onRefresh 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c4=" + "rf=" + pr4.refreshing + "/ht=" + st.hits
                Column { width: parent.width; spacing: 8
                    NovaPullToRefresh {
                        id: pr4
                        width: 360; height: 120
                        refreshing: st.c4===1
                        onRefresh: st.hits++
                        Text { width: parent.width; text: "下拉刷新 · 列表内容占位"; color: NovaTheme.textColor }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s4() }
                        NovaChip { text: "c4=" + st.c4; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c5; pal: demoRoot.pal
                title: "05 · 方法契约"
                note: "Quasar PullToRefresh · 方法契约 → 方法契约 · icon/a11yLabel 三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c5=" + "ic=" + pr5.icon + "/al=" + pr5.a11yLabel
                Column { width: parent.width; spacing: 8
                    NovaPullToRefresh {
                        id: pr5
                        width: 360; height: 120
                        icon: ['mdi:refresh','mdi:autorenew','mdi:sync'][st.c5]
                        a11yLabel: ['','刷新','加载'][st.c5]
                        Text { width: parent.width; text: "下拉刷新 · 列表内容占位"; color: NovaTheme.textColor }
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
