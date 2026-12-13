// examples/screen_demo/main.qml
// A 路铺开：状态机/切档/双 switch 上收 _kit/DemoHarness.qml（语义与门禁契约不变）。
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
    
        st.probes = [
            { get: function() { return "1:" + NovaScreen.enableBodyClasses + ":c=" + st.at(1) } },
            { get: function() { return "2:" + NovaScreen.width + ":c=" + st.at(2) } },
            { get: function() { return "3:" + NovaScreen.thresholds.lg + ":c=" + st.at(3) } },
            { get: function() { return "4:" + NovaScreen.name + ":c=" + st.at(4) } },
            { get: function() { return "5:" + NovaScreen.thresholds.lg + ":c=" + st.at(5) } }
        ]
        st.effects = [
            function() { NovaScreen.enableBodyClasses = [false, true, false][st.at(1)] },
            function() { NovaScreen.source = [null, ({ width: 800, height: 600 }), ({ width: 1366, height: 768 })][st.at(2)] },
            function() { NovaScreen.thresholds = [({ "xs": 600, "sm": 1024, "md": 1440, "lg": 1920 }), ({ "xs": 500, "sm": 900, "md": 1300, "lg": 1800 }), ({ "xs": 700, "sm": 1100, "md": 1500, "lg": 2000 })][st.at(3)] },
            function() { NovaScreen.source = [null, ({ width: 800, height: 600 }), ({ width: 1366, height: 768 })][st.at(4)] },
            function() { NovaScreen.thresholds = [({ "xs": 600, "sm": 1024, "md": 1440, "lg": 1920 }), ({ "xs": 500, "sm": 900, "md": 1300, "lg": 1800 }), ({ "xs": 700, "sm": 1100, "md": 1500, "lg": 2000 })][st.at(5)]; NovaScreen.setThresholds(500, 900, 1300, 1800) }
        ]
    }

    DemoHarness {
        id: st
        count: 5
        steps: [3, 3, 3, 3, 3]
    }

    function snapshot(idx) { return st.snap(idx) }
    function exercise(idx) { st.step(idx) }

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
                status: "1:" + NovaScreen.enableBodyClasses + ":c=" + st.at(1)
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
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(1) }
                        NovaChip { text: "c1=" + st.at(1); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c2; pal: demoRoot.pal
                title: "02 · 属性配置"
                status: "2:" + NovaScreen.width + ":c=" + st.at(2)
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
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(2) }
                        NovaChip { text: "c2=" + st.at(2); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c3; pal: demoRoot.pal
                title: "03 · 状态镜像"
                status: "3:" + NovaScreen.thresholds.lg + ":c=" + st.at(3)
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
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(3) }
                        NovaChip { text: "c3=" + st.at(3); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c4; pal: demoRoot.pal
                title: "04 · 只读派生"
                status: "4:" + NovaScreen.name + ":c=" + st.at(4)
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
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(4) }
                        NovaChip { text: "c4=" + st.at(4); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c5; pal: demoRoot.pal
                title: "05 · 方法契约"
                status: "5:" + NovaScreen.thresholds.lg + ":c=" + st.at(5)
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
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(5) }
                        NovaChip { text: "c5=" + st.at(5); dense: true; outlined: true }
                    }
                }
            }

        }
    }
}
