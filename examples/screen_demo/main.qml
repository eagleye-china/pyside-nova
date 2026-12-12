// examples/screen_demo/main.qml
// NovaScreen · Usage 5 节「逐节真交互」标杆页（T132 平台/主题/无障碍服务类手写，非生成物）。
// qmllint disable unqualified missing-property
import QtQuick
import Nova.Services
import Nova.Controls
import "../_kit"

Item {
    id: demoRoot
    property var pal: null
    readonly property string componentName: "NovaScreen"
    readonly property var sections: ["基本用法", "属性配置", "状态镜像", "只读派生", "方法契约"]
    property var cards: []
    Component.onCompleted: {
        demoRoot.cards = [c1, c2, c3, c4, c5]
        NovaScreen.enableBodyClasses = false
        NovaScreen.source = null
        NovaScreen.thresholds = ({ "xs": 600, "sm": 1024, "md": 1440, "lg": 1920 })
    }

    QtObject {
        id: st
        property int c1: 0
        property int c2: 0
        property int c3: 0
        property int c4: 0
        property int c5: 0
        property int hits: 0
    }

    function s1() { st.c1=(st.c1+1)%3; NovaScreen.enableBodyClasses = [false, true, false][st.c1] }
    function s2() { st.c2=(st.c2+1)%3; NovaScreen.source = [null, ({ width: 800, height: 600 }), ({ width: 1366, height: 768 })][st.c2] }
    function s3() { st.c3=(st.c3+1)%3; NovaScreen.thresholds = [({ "xs": 600, "sm": 1024, "md": 1440, "lg": 1920 }), ({ "xs": 500, "sm": 900, "md": 1300, "lg": 1800 }), ({ "xs": 700, "sm": 1100, "md": 1500, "lg": 2000 })][st.c3] }
    function s4() { st.c4=(st.c4+1)%3; NovaScreen.source = [null, ({ width: 800, height: 600 }), ({ width: 1366, height: 768 })][st.c4] }
    function s5() { st.c5=(st.c5+1)%3; NovaScreen.thresholds = [({ "xs": 600, "sm": 1024, "md": 1440, "lg": 1920 }), ({ "xs": 500, "sm": 900, "md": 1300, "lg": 1800 }), ({ "xs": 700, "sm": 1100, "md": 1500, "lg": 2000 })][st.c5]; NovaScreen.setThresholds(500, 900, 1300, 1800) }

    function snapshot(idx) {
        switch (idx) {
        case 1: return "1:" + NovaScreen.enableBodyClasses + ":c=" + st.c1
        case 2: return "2:" + NovaScreen.width + ":c=" + st.c2
        case 3: return "3:" + NovaScreen.thresholds.lg + ":c=" + st.c3
        case 4: return "4:" + NovaScreen.name + ":c=" + st.c4
        case 5: return "5:" + NovaScreen.thresholds.lg + ":c=" + st.c5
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
                status: "1:" + NovaScreen.enableBodyClasses + ":c=" + st.c1
                note: "NovaScreen（单例服务直读直写，visual 占位） · 基本用法 → 三档切换读回（T132 平台/主题/无障碍服务类逐节真交互标杆，组件/单例属性位真实切换读回 + 方法契约内省驱动；native-usage 自研契约事实源与 Quasar dev 示例目录并列留档，六项 404 如实标注、不混为 1:1；受控语义坑位 22 等效驱动，不宣称全链路 v-model 复刻）。"
                Column { width: parent.width; spacing: 8
                    Item { width: 220; height: 44
                        Rectangle { anchors.fill: parent; radius: 4
                            color: (demoRoot.pal ? demoRoot.pal.surfaceAlt : NovaTheme.surfaceAlt)
                            border.width: 1; border.color: (demoRoot.pal ? demoRoot.pal.outline : NovaTheme.outline)
                        }
                        // 单例服务：直接读写单例属性，非可实例化对象（坑位 128）。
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
                status: "2:" + NovaScreen.width + ":c=" + st.c2
                note: "NovaScreen（单例服务直读直写，visual 占位） · 属性配置 → 三档切换读回（T132 平台/主题/无障碍服务类逐节真交互标杆，组件/单例属性位真实切换读回 + 方法契约内省驱动；native-usage 自研契约事实源与 Quasar dev 示例目录并列留档，六项 404 如实标注、不混为 1:1；受控语义坑位 22 等效驱动，不宣称全链路 v-model 复刻）。"
                Column { width: parent.width; spacing: 8
                    Item { width: 220; height: 44
                        Rectangle { anchors.fill: parent; radius: 4
                            color: (demoRoot.pal ? demoRoot.pal.surfaceAlt : NovaTheme.surfaceAlt)
                            border.width: 1; border.color: (demoRoot.pal ? demoRoot.pal.outline : NovaTheme.outline)
                        }
                        // 单例服务：直接读写单例属性，非可实例化对象（坑位 128）。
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
                status: "3:" + NovaScreen.thresholds.lg + ":c=" + st.c3
                note: "NovaScreen（单例服务直读直写，visual 占位） · 状态镜像 → 三档切换读回（T132 平台/主题/无障碍服务类逐节真交互标杆，组件/单例属性位真实切换读回 + 方法契约内省驱动；native-usage 自研契约事实源与 Quasar dev 示例目录并列留档，六项 404 如实标注、不混为 1:1；受控语义坑位 22 等效驱动，不宣称全链路 v-model 复刻）。"
                Column { width: parent.width; spacing: 8
                    Item { width: 220; height: 44
                        Rectangle { anchors.fill: parent; radius: 4
                            color: (demoRoot.pal ? demoRoot.pal.surfaceAlt : NovaTheme.surfaceAlt)
                            border.width: 1; border.color: (demoRoot.pal ? demoRoot.pal.outline : NovaTheme.outline)
                        }
                        // 单例服务：直接读写单例属性，非可实例化对象（坑位 128）。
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
                status: "4:" + NovaScreen.name + ":c=" + st.c4
                note: "NovaScreen（单例服务直读直写，visual 占位） · 只读派生 → 三档切换读回（T132 平台/主题/无障碍服务类逐节真交互标杆，组件/单例属性位真实切换读回 + 方法契约内省驱动；native-usage 自研契约事实源与 Quasar dev 示例目录并列留档，六项 404 如实标注、不混为 1:1；受控语义坑位 22 等效驱动，不宣称全链路 v-model 复刻）。"
                Column { width: parent.width; spacing: 8
                    Item { width: 220; height: 44
                        Rectangle { anchors.fill: parent; radius: 4
                            color: (demoRoot.pal ? demoRoot.pal.surfaceAlt : NovaTheme.surfaceAlt)
                            border.width: 1; border.color: (demoRoot.pal ? demoRoot.pal.outline : NovaTheme.outline)
                        }
                        // 单例服务：直接读写单例属性，非可实例化对象（坑位 128）。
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
                status: "5:" + NovaScreen.thresholds.lg + ":c=" + st.c5
                note: "NovaScreen（单例服务直读直写，visual 占位） · 方法契约 → 方法契约内省驱动 + 三档切换读回（T132 平台/主题/无障碍服务类逐节真交互标杆，组件/单例属性位真实切换读回 + 方法契约内省驱动；native-usage 自研契约事实源与 Quasar dev 示例目录并列留档，六项 404 如实标注、不混为 1:1；受控语义坑位 22 等效驱动，不宣称全链路 v-model 复刻）。"
                Column { width: parent.width; spacing: 8
                    Item { width: 220; height: 44
                        Rectangle { anchors.fill: parent; radius: 4
                            color: (demoRoot.pal ? demoRoot.pal.surfaceAlt : NovaTheme.surfaceAlt)
                            border.width: 1; border.color: (demoRoot.pal ? demoRoot.pal.outline : NovaTheme.outline)
                        }
                        // 单例服务：直接读写单例属性，非可实例化对象（坑位 128）。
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
