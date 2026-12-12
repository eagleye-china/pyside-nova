// examples/icon_demo/main.qml
// NovaIcon · Quasar Usage 10 节「逐节真交互」标杆页（第⑦批手写，非生成物）。
// 规格：每节 = 真实组件实例 + 可操作控件 + 状态行可见反馈 + signal 接线；
//   页级 snapshot(idx)/exercise(idx) 供门禁真机逐节取证，演练按钮与 exercise 同路径。
// qmllint disable unqualified missing-property
import QtQuick
import Nova.Services
import Nova.Design
import Nova.Controls
import "../_kit"

Item {
    id: demoRoot
    property var pal: null
    readonly property string componentName: "NovaIcon"
    readonly property var sections: ["Size & colors", "Webfont usage", "Material Symbols variations", "Naming convention", "Svg usage", "Import guide", "Svg icon format", "Public folder images", "Bundled images", "Inline images"]
    property var cards: []
    // 动态图标颜色映射：name -> color（对标 q-icon 的 color 属性）。
    //   provider URL 按 name 查表拼 Iconify ?color= 参数，SVG 自带颜色；
    //   NovaIcon 设 monochrome:false 保留原色（本机在线 SVG 经 MultiEffect 着色失效）。
    readonly property var iconColor: ({
        "font_download": "#1976D2", "warning": "#F5A623", "format_size": "#CCCCCC",
        "print": "#009688", "today": "#EF6C00", "style": "#5B6EF5",
        "home": "#E53935", "star": "#F5A623", "check": "#26A69A"
    })
    Component.onCompleted: {
        demoRoot.cards = [c1, c2, c3, c4, c5, c6, c7, c8, c9, c10]
        // 动态图标资源（对标 Quasar QIcon name）：裸 name 经 NovaIconSet.resolve → provider
        //   在线拉取 SVG，改 name 即换图标——真正动态，非预下载静态 SVG。
        //   内置 material provider 的 jsdelivr 在本机 TLS 握手失败，故页级覆盖为 Iconify REST
        //   （api.iconify.design/material-symbols/<name>.svg?color=<色>，色由 iconColor 映射查表）；
        //   本机在线 SVG 经 MultiEffect 着色失效，故 URL 自带 ?color + monochrome:false 保留原色。
        //   不设本地图标根 → name 一律走在线动态通道。
        NovaIconSet.registerProvider("material", {
            kind: "svg", colorize: true,
            url: function (name) {
                var c = demoRoot.iconColor[name] !== undefined ? demoRoot.iconColor[name] : "#000000"
                return "https://api.iconify.design/material-symbols/"
                       + String(name).replace(/_/g, "-") + ".svg?color=" + encodeURIComponent(c)
            }
        })
        NovaTheme.iconLocalRoot = ""   // 清空：强制 name 走在线动态资源，不读本地静态包
    }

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
        property int hits: 0
    }

    // ── 逐节真实交互函数 ──
    function s1() { st.c1=(st.c1+1)%3 }
    function s2() { st.c2=(st.c2+1)%3 }
    function s3() { st.c3=(st.c3+1)%2 }
    function s4() { st.c4=(st.c4+1)%2 }
    function s5() { st.c5=(st.c5+1)%2 }
    function s6() { st.c6=(st.c6+1)%2 }
    function s7() { st.c7=(st.c7+1)%3 }
    function s8() { st.c8=(st.c8+1)%2 }
    function s9() { st.c9=(st.c9+1)%3 }
    function s10() { st.c10=(st.c10+1)%3 }

    // ── 门禁取证钩子 ──
    function snapshot(idx) {
        switch (idx) {
        case 1: return "1:" + "sz=" + (ic1.size)
        case 2: return "2:" + "ic=" + (ic2.icon)
        case 3: return "3:" + "mv=" + (ic3.materialSymbolsVariations)
        case 4: return "4:" + "nc=" + (ic4.namingConvention)
        case 5: return "5:" + "mc=" + (ic5.monochrome)
        case 6: return "6:" + "ig=" + (ic6.importGuide)
        case 7: return "7:" + "cl=" + (ic7.color)
        case 8: return "8:" + "cf=" + (ic8.cloudFallback)
        case 9: return "9:" + "al=" + (ic9.a11yLabel)
        case 10: return "10:" + "sz=" + (ic10.size)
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
                    model: 10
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
                title: "01 · Size & colors"
                note: "Quasar QIcon · Size & colors → size/colors 尺寸三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c1=" + "sz=" + (ic1.size)
                Column { width: parent.width; spacing: 8
                    // 对标伙伴给定的 QIcon 六连：font_download / warning / format_size /
                    //   print / today / style，裸 name + color + size 走 Iconify 在线动态 SVG。
                    //   color 经 iconColor 映射拼入 ?color= URL；ic1.size 随演练三档切换，
                    //   snapshot 仍读 ic1.size 保证前≠后。
                    Flow { width: parent.width; spacing: 14
                        NovaIcon { icon: "font_download"; size: ic1.size; color: "#1976D2"; monochrome: false }
                        NovaIcon { icon: "warning";      size: ic1.size; color: "#F5A623"; monochrome: false }
                        NovaIcon { icon: "format_size";  size: ic1.size; color: "#CCCCCC"; monochrome: false }
                        NovaIcon { icon: "print";        size: ic1.size; color: "#009688"; monochrome: false }
                        NovaIcon { icon: "today";        size: ic1.size; color: "#EF6C00"; monochrome: false }
                        NovaIcon { icon: "style";        size: ic1.size; color: "#5B6EF5"; monochrome: false }
                    }
                    NovaIcon {
                        id: ic1
                        icon: "home"; monochrome: false
                        size: [24,32,48][st.c1]
                        visible: false   // 演练状态载体（六连图标 size 绑定于此，本身不占位）
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s1() }
                        NovaChip { text: "c1=" + st.c1 + " size=" + ic1.size; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c2; pal: demoRoot.pal
                title: "02 · Webfont usage"
                note: "Quasar QIcon · Webfont usage → icon webfont 三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c2=" + "ic=" + (ic2.icon)
                Column { width: parent.width; spacing: 8
                    NovaIcon {
                        id: ic2
                        size: 32
                        icon: ['home','warning','print'][st.c2]; monochrome: false
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s2() }
                        NovaChip { text: "c2=" + st.c2; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c3; pal: demoRoot.pal
                title: "03 · Material Symbols variations"
                note: "Quasar QIcon · Material Symbols variations → materialSymbolsVariations 平台位 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c3=" + "mv=" + (ic3.materialSymbolsVariations)
                Column { width: parent.width; spacing: 8
                    NovaIcon {
                        id: ic3
                        icon: "home"; monochrome: false
                        size: 32
                        materialSymbolsVariations: st.c3===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s3() }
                        NovaChip { text: "c3=" + st.c3; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c4; pal: demoRoot.pal
                title: "04 · Naming convention"
                note: "Quasar QIcon · Naming convention → namingConvention 平台位 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c4=" + "nc=" + (ic4.namingConvention)
                Column { width: parent.width; spacing: 8
                    NovaIcon {
                        id: ic4
                        icon: "home"; monochrome: false
                        size: 32
                        namingConvention: st.c4===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s4() }
                        NovaChip { text: "c4=" + st.c4; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c5; pal: demoRoot.pal
                title: "05 · Svg usage"
                note: "Quasar QIcon · Svg usage → monochrome SVG 档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c5=" + "mc=" + (ic5.monochrome)
                Column { width: parent.width; spacing: 8
                    NovaIcon {
                        id: ic5
                        icon: "home"
                        size: 32
                        monochrome: st.c5===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s5() }
                        NovaChip { text: "c5=" + st.c5; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c6; pal: demoRoot.pal
                title: "06 · Import guide"
                note: "Quasar QIcon · Import guide → importGuide 平台位 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c6=" + "ig=" + (ic6.importGuide)
                Column { width: parent.width; spacing: 8
                    NovaIcon {
                        id: ic6
                        icon: "home"; monochrome: false
                        size: 32
                        importGuide: st.c6===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s6() }
                        NovaChip { text: "c6=" + st.c6; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c7; pal: demoRoot.pal
                title: "07 · Svg icon format"
                note: "Quasar QIcon · Svg icon format → color SVG 格式三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c7=" + "cl=" + (ic7.color)
                Column { width: parent.width; spacing: 8
                    NovaIcon {
                        id: ic7
                        icon: "home"; monochrome: false
                        size: 32
                        color: ['#1976d2','#e91e63','#4caf50'][st.c7]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s7() }
                        NovaChip { text: "c7=" + st.c7; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c8; pal: demoRoot.pal
                title: "08 · Public folder images"
                note: "Quasar QIcon · Public folder images → cloudFallback 公共目录档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c8=" + "cf=" + (ic8.cloudFallback)
                Column { width: parent.width; spacing: 8
                    NovaIcon {
                        id: ic8
                        icon: "home"; monochrome: false
                        size: 32
                        cloudFallback: st.c8===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s8() }
                        NovaChip { text: "c8=" + st.c8; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c9; pal: demoRoot.pal
                title: "09 · Bundled images"
                note: "Quasar QIcon · Bundled images → a11yLabel 打包图片三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c9=" + "al=" + (ic9.a11yLabel)
                Column { width: parent.width; spacing: 8
                    NovaIcon {
                        id: ic9
                        icon: "home"; monochrome: false
                        size: 32
                        a11yLabel: ['','home','图标'][st.c9]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s9() }
                        NovaChip { text: "c9=" + st.c9; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c10; pal: demoRoot.pal
                title: "10 · Inline images"
                note: "Quasar QIcon · Inline images → size 内联图片三档 切换读回（说明性用法的 Qt 等效，如实标注）。"
                status: "c10=" + "sz=" + (ic10.size)
                Column { width: parent.width; spacing: 8
                    NovaIcon {
                        id: ic10
                        icon: "home"; monochrome: false
                        size: [32,40,56][st.c10]
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s10() }
                        NovaChip { text: "c10=" + st.c10; dense: true; outlined: true }
                    }
                }
            }

        }
    }
}
