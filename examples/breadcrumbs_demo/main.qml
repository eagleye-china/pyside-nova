// examples/breadcrumbs_demo/main.qml
// NovaBreadcrumbs · Usage 页：1:1 对标 Quasar QBreadcrumbs Usage 的 3 节（Basic → Connecting to Vue Router）。
// 页根是 Item（由 examples/gallery/usage_host.qml 的 Loader 装载），三象色板由宿主经 pal 注入；
// 卡片数 / sections 由 scripts/verify_usage_gallery.py 与 Usage 缓存硬比对。
// 如实口径：DOC_NOTE / CAPABILITY / INTEGRATION 位是可配置可观测的状态镜像，不是视觉复刻。
// qmllint disable unqualified
import QtQuick
import Nova.Services
import Nova.Controls
import "../_kit"

Item {
    id: page
    property var pal: null
    readonly property string componentName: "NovaBreadcrumbs"
    readonly property var sections: ["Basic", "Design", "Connecting to Vue Router"]
    property var cards: []
    property string crumb: "首页"
    Component.onCompleted:
        page.cards = [c1, c2, c3]

    Flickable {
        id: flick
        objectName: "demoFlick"
        anchors.fill: parent
        contentWidth: col.width
        contentHeight: col.height + 32
        clip: true
        flickableDirection: Flickable.VerticalFlick
        Column {
            id: col
            x: 16
            y: 16
            width: flick.width - 32
            spacing: 14
            DemoCard {
                id: c1
                pal: page.pal
                title: "01 · Basic"
                note: "Quasar QBreadcrumbs Basic → 本库 NovaBreadcrumbs：default 槽放 NovaBreadcrumbsEl，容器自动在条目间插 separator；点击只发 clicked，由宿主写回状态。"
                status: "当前页：" + page.crumb
                Column {
                    width: parent.width
                    spacing: 8
                    NovaBreadcrumbs {
                        width: parent.width
                        a11yLabel: "位置导航"
                        NovaBreadcrumbsEl { label: "首页"; onClicked: page.crumb = "首页" }
                        NovaBreadcrumbsEl { label: "组件"; onClicked: page.crumb = "组件" }
                        NovaBreadcrumbsEl { label: "面包屑"; onClicked: page.crumb = "面包屑" }
                    }
                    Text { text: "分隔符由容器自动插入，条目无 to/href（Qt Quick 无路由）"; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: page.pal ? page.pal.textMuted : NovaTheme.textMuted }
                }
            }

            DemoCard {
                id: c2
                pal: page.pal
                title: "02 · Design"
                note: "Quasar QBreadcrumbs Design → 本库 separator / separatorColor / activeTint / gutter / align / separatorDelegate；gutter 六档 none/xs/sm/md/lg/xl，align 三档，如实对标。"
                status: "Design 三例：自定义分隔符 / gutter lg / align center"
                Column {
                    width: parent.width
                    spacing: 10
                    NovaBreadcrumbs {
                        width: parent.width
                        separator: "›"
                        activeTint: page.pal ? page.pal.secondary : "#26A69A"
                        NovaBreadcrumbsEl { label: "首页" }
                        NovaBreadcrumbsEl { label: "文档" }
                        NovaBreadcrumbsEl { label: "设计" }
                    }
                    NovaBreadcrumbs {
                        width: parent.width
                        gutter: "lg"
                        NovaBreadcrumbsEl { label: "A" }
                        NovaBreadcrumbsEl { label: "B" }
                        NovaBreadcrumbsEl { label: "C" }
                    }
                    NovaBreadcrumbs {
                        width: parent.width
                        align: "center"
                        separatorColor: page.pal ? page.pal.accent : "#FF7043"
                        NovaBreadcrumbsEl { label: "左" }
                        NovaBreadcrumbsEl { label: "中" }
                        NovaBreadcrumbsEl { label: "右" }
                    }
                }
            }

            DemoCard {
                id: c3
                pal: page.pal
                title: "03 · Connecting to Vue Router"
                note: "Quasar QBreadcrumbs Connecting to Vue Router 属 INTEGRATION：Qt Quick 无 Vue Router，`to` / `href` 未复刻；条目点击统一 `clicked` 信号，由宿主受控状态 `crumb` 接线（如实标注）。"
                status: "受控状态：" + page.crumb
                Column {
                    width: parent.width
                    spacing: 8
                    NovaBreadcrumbs {
                        width: parent.width
                        activeTint: page.pal ? page.pal.primary : NovaTheme.primary
                        NovaBreadcrumbsEl { label: "首页"; onClicked: page.crumb = "首页" }
                        NovaBreadcrumbsEl { label: "组件"; onClicked: page.crumb = "组件" }
                        NovaBreadcrumbsEl { label: "面包屑"; onClicked: page.crumb = "面包屑" }
                    }
                    NovaChip { text: "当前：" + page.crumb; dense: true; outlined: true }
                }
            }

            Item { width: 1; height: 8 }
        }
    }
}
