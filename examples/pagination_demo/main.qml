// examples/pagination_demo/main.qml
// NovaPagination · Usage 页：1:1 对标 Quasar QPagination Usage 的 7 节（Design → Localized digits v2.31+）。
// 页根是 Item（由 examples/gallery/usage_host.qml 的 Loader 装载），三象色板由宿主经 pal 注入；
// 卡片数 / sections 由 scripts/verify_usage_gallery.py 与 Usage 缓存硬比对。
// 如实口径：DOC_NOTE / CAPABILITY / INTEGRATION 位是可配置可观测的状态镜像，不是视觉复刻。
// qmllint disable unqualified
import QtQuick
import Nova.Services
import Nova.Controls
import "../_kit"

Item {
    id: root
    property var pal: null
    readonly property string componentName: "NovaPagination"
    readonly property var sections: ["Design", "Custom icons", "With input", "Max pages shown", "Handling boundary", "Custom ellipsis v2.30+", "Localized digits v2.31+"]
    property var cards: []
    property int pg: 3
    property int boundHint: 0
    Component.onCompleted:
        root.cards = [c1, c2, c3, c4, c5, c6, c7]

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
                pal: root.pal
                title: "01 · Design"
                note: "Quasar QPagination Design → 本库 NovaPagination：page / pages / activeColor / disable / arrows / boundaryLinks；受控模式（坑位 22）组件不自写 page，只发 pageRequested(int page)，宿主写回。"
                status: "当前页=" + root.pg + " / pages=12"
                Column {
                    width: parent.width
                    spacing: 8
                    NovaPagination { id: pgDesign; width: parent.width; page: root.pg; pages: 12; activeColor: root.pal ? root.pal.primary : NovaTheme.primary; onPageRequested: function (p) { root.pg = p } }
                    NovaChip { text: "点击页码 → pageRequested(int) → 宿主写回"; dense: true; outlined: true }
                }
            }

            DemoCard {
                id: c2
                pal: root.pal
                title: "02 · Custom icons"
                note: "Quasar QPagination Custom icons → 本库 arrows / boundaryLinks 开合控制前后与首末按钮；图标形态由库内建，无独立 icon prop（如实标注、不虚报复刻）。"
                status: "两例：仅 arrows / arrows + boundaryLinks"
                Column {
                    width: parent.width
                    spacing: 10
                    NovaPagination { width: parent.width; page: root.pg; pages: 8; arrows: true; onPageRequested: function (p) { root.pg = p } }
                    NovaPagination { width: parent.width; page: root.pg; pages: 8; arrows: true; boundaryLinks: true; onPageRequested: function (p) { root.pg = p } }
                }
            }

            DemoCard {
                id: c3
                pal: root.pal
                title: "03 · With input"
                note: "Quasar QPagination With input → 本库 inputStyle CAPABILITY 位（可配置可观测）；Qt Quick 侧输入跳转由宿主 NovaBtn + requestPage() 接线，如实标注 INTEGRATION。"
                status: "requestPage() 宿主接线 · 当前=" + root.pg
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingM
                    NovaPagination { id: pgInput; width: parent.width - 220; page: root.pg; pages: 12; inputStyle: "outlined"; onPageRequested: function (p) { root.pg = p } }
                    NovaBtn { text: "跳到第 7 页"; size: "sm"; onClicked: pgInput.requestPage(7) }
                }
            }

            DemoCard {
                id: c4
                pal: root.pal
                title: "04 · Max pages shown"
                note: "Quasar QPagination Max pages shown → 本库 maxPages（可见页码数）+ visiblePages() 方法，如实对标。"
                status: "maxPages 三档：3 / 5 / 9 · visiblePages 长度=" + pgMax.visiblePages().length
                Column {
                    width: parent.width
                    spacing: 10
                    NovaPagination { id: pgMax; width: parent.width; page: root.pg; pages: 20; maxPages: 3; onPageRequested: function (p) { root.pg = p } }
                    NovaPagination { width: parent.width; page: root.pg; pages: 20; maxPages: 5; onPageRequested: function (p) { root.pg = p } }
                    NovaPagination { width: parent.width; page: root.pg; pages: 20; maxPages: 9; onPageRequested: function (p) { root.pg = p } }
                }
            }

            DemoCard {
                id: c5
                pal: root.pal
                title: "05 · Handling boundary"
                note: "Quasar QPagination Handling boundary → 本库 nextPage() / prevPage() 在边界由 requestPage 钳制，disable 全禁；如实对标边界语义。"
                status: "边界三例：disable / 首页 prevPage 无效 / 末页 nextPage 无效"
                Column {
                    width: parent.width
                    spacing: 10
                    NovaPagination { width: parent.width; page: root.pg; pages: 12; disable: true }
                    NovaPagination { id: pgBound; width: parent.width; page: 1; pages: 12; boundaryLinks: true; onPageRequested: function (p) { root.boundHint = p } }
                    Flow {
                        width: parent.width
                        spacing: NovaTheme.spacingS
                        NovaBtn { text: "prevPage()"; size: "sm"; variant: "flat"; onClicked: pgBound.prevPage() }
                        NovaBtn { text: "nextPage()"; size: "sm"; variant: "flat"; onClicked: pgBound.nextPage() }
                    }
                }
            }

            DemoCard {
                id: c6
                pal: root.pal
                title: "06 · Custom ellipsis v2.30+"
                note: "Quasar QPagination Custom ellipsis v2.30+ → 本库 ellipses 开关（可见页码省略号）；省略号字符由库内建、无独立 slot prop，如实标注不虚报复刻。"
                status: "ellipses 两例：开启 / 关闭，pages=20 时可见页码差异"
                Column {
                    width: parent.width
                    spacing: 10
                    NovaPagination { width: parent.width; page: root.pg; pages: 20; maxPages: 5; ellipses: true; onPageRequested: function (p) { root.pg = p } }
                    NovaPagination { width: parent.width; page: root.pg; pages: 20; maxPages: 5; ellipses: false; onPageRequested: function (p) { root.pg = p } }
                }
            }

            DemoCard {
                id: c7
                pal: root.pal
                title: "07 · Localized digits v2.31+"
                note: "Quasar QPagination Localized digits v2.31+ → 本库无独立本地化数字 prop（如实标注 DOC_NOTE）；页码文本由库统一渲染，本地化由宿主 NovaI18n 接线（INTEGRATION）。"
                status: "本地化数字为宿主接线项；组件侧无独立 prop、不虚报复刻"
                Column {
                    width: parent.width
                    spacing: 8
                    NovaPagination { width: parent.width; page: root.pg; pages: 12; onPageRequested: function (p) { root.pg = p } }
                    Text { text: "INTEGRATION · 本地化数字由宿主 NovaI18n 提供，QML 侧无独立 prop"; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: root.pal ? root.pal.textMuted : NovaTheme.textMuted }
                }
            }

            Item { width: 1; height: 8 }
        }
    }
}
