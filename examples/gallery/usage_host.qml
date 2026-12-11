// examples/gallery/usage_host.qml
// Usage Gallery 统一宿主：单窗口 + 左导航 + 右动态 Loader，装载 examples/*_demo 的 Usage 页。
// demo 目录由 gallery_launch.py 按 demo.json 约定自动发现，inject 成 demoCatalogJson 字符串，
// QML 侧 JSON.parse 得真数组（避开坑位 70：Python 注入的 QVariantList 在 QML 侧 Array.isArray() 恒 false）。
// 三象色板 / 主题 / 导航 / 取证钩子全在宿主一处，任一 demo 页只管自己的 Usage 卡片。
// qmllint disable unqualified missing-property
import QtQuick
import QtQuick.Controls
import Nova.Services
import Nova.Controls
import Nova.Orbit 1.0
import "../_kit"

ApplicationWindow {
    id: host
    width: 1360
    height: 920
    minimumWidth: 1024
    minimumHeight: 680
    visible: true
    title: "pyside-nova · Usage Gallery（Quasar Usage 1:1 对标）"
    color: appPal.page

    // Python 注入 context property：demoCatalogJson（清单 JSON 字符串）与 initialDemo（初始页名）。
    // 坑位：不可在根对象再声明同名 property，根属性会遮蔽 context property（曾致 catalog.items 恒为空）。
    function syncSystemTitleBar(code) {
        // context property 由 gallery_launch.py 注入；门禁子进程未注入时
        // typeof 为 "undefined"，跳过即可（离屏无系统标题栏，无需同步）。
        if (typeof titleBarBridge !== "undefined")
            titleBarBridge.syncTheme(code)
    }

    Component.onCompleted: {
        NovaScreen.source = host
        if (typeof novaIconLocalRoot !== "undefined" && novaIconLocalRoot !== "")
            NovaTheme.iconLocalRoot = novaIconLocalRoot
        // 窗口创建后同步一次系统原生标题栏（默认亮色）
        Qt.callLater(function () { host.syncSystemTitleBar(host.themeMode) })
        const names = catalog.items.map(function (e) { return e.name })
        const i = names.indexOf(initialDemo)
        if (i >= 0) {
            demoNav.currentIndex = i
            // --demo 指向 window 模式时由宿主统一打开独立窗口，不必再点按钮
            if (catalog.items[i].mode === "window") {
                const url = catalog.items[i].url
                Qt.callLater(function () { host.openStandalone(url) })
            }
        }
    }

    QtObject {
        id: catalog
        readonly property var items: JSON.parse(demoCatalogJson)
        readonly property int sectionTotal: {
            let n = 0
            for (let i = 0; i < items.length; i++)
                n += items[i].sectionCount
            return n
        }
    }

    DemoPalette { id: appPal }

    // 导航索引同时是离屏门禁的取证钩子（objectName 可被 Python findChild 定位）
    Rectangle {
        id: demoNav
        objectName: "demoNav"
        property int currentIndex: 0
        visible: false
        width: 0
        height: 0
    }

    readonly property var current: catalog.items.length > demoNav.currentIndex
                                   ? catalog.items[demoNav.currentIndex] : null

    function applyTheme(code) {
        appPal.mode = code
        NovaTheme.setDark(code !== "light")
        NovaTheme.setBrand(appPal.primary)
        // 深空 / 暗色时，Windows 系统原生标题栏同步变暗（DWM 沉浸式暗色 +
        // caption 颜色对齐 DemoPalette.surface）；亮色恢复默认亮标题栏。
        host.syncSystemTitleBar(code)
    }

    // window 模式（既有独立 ApplicationWindow demo）：动态创建真窗口，仍由本宿主统一调用。
    // 动态创建的窗口不进 QQmlApplicationEngine.rootObjects()（那是 load() 的账本），
    // 故宿主自己持有引用：既防 GC（坑位 77），也供离屏门禁取证件数 / visible。
    property var standaloneWindows: []

    function openStandalone(url) {
        const c = Qt.createComponent(url)
        if (c.status === Component.Ready) {
            const w = c.createObject(null)
            if (w !== null) {
                host.standaloneWindows.push(w)
                w.show()
            } else {
                console.warn("独立窗口创建失败:", url)
            }
        } else if (c.status === Component.Error) {
            console.warn("独立窗口组件加载失败:", c.errorString())
        }
    }

    readonly property var themeOptions: [
        { label: "亮色", value: "light" },
        { label: "深空", value: "deepspace" },
        { label: "暗色", value: "dark" }
    ]
    property string themeMode: "light"

    Column {
        anchors.fill: parent
        anchors.margins: NovaTheme.spacingL
        spacing: NovaTheme.spacingM

        // ── 顶栏 ──────────────────────────────────────────────
        Rectangle {
            width: parent.width
            height: 64
            radius: NovaTheme.radiusM
            color: appPal.surface
            border.width: 1
            border.color: appPal.outline

            Row {
                anchors {
                    left: parent.left; right: parent.right
                    top: parent.top; bottom: parent.bottom
                    margins: NovaTheme.spacingM
                }
                spacing: NovaTheme.spacingM

                Column {
                    width: parent.width - 560
                    anchors.verticalCenter: parent.verticalCenter
                    spacing: 2
                    Text {
                        width: parent.width
                        text: "pyside-nova · Usage Gallery"
                        font.family: NovaTheme.fontFamily
                        font.pixelSize: NovaTheme.fontL
                        font.bold: true
                        color: appPal.textColor
                    }
                    Text {
                        width: parent.width
                        text: "每组件一个 *_demo 页 · 逐节 1:1 对标 Quasar 2.35.5 Usage · 库组件优先 · 三象真三档色板"
                        font.family: NovaTheme.fontFamily
                        font.pixelSize: NovaTheme.fontXS
                        color: appPal.textMuted
                        elide: Text.ElideRight
                    }
                }

                NovaChip {
                    anchors.verticalCenter: parent.verticalCenter
                    text: catalog.items.length + " 个 demo / " + catalog.sectionTotal + " 节"
                    outlined: true
                    dense: true
                    tint: appPal.positive
                }

                NovaSegmented {
                    id: themeSegment
                    anchors.verticalCenter: parent.verticalCenter
                    width: 210
                    size: "sm"
                    dense: true
                    modelValue: host.themeMode
                    options: host.themeOptions
                    a11yLabel: "主题三象：亮色 / 深空 / 暗色"
                    onValueChanged: function (code) {
                        host.themeMode = code
                        host.applyTheme(code)
                    }
                }
            }
        }

        // ── 主体：左导航 + 右 Usage 页 ─────────────────────────
        Item {
            width: parent.width
            height: parent.height - 64 - 32 - NovaTheme.spacingM * 2

            Rectangle {
                id: navPane
                anchors { left: parent.left; top: parent.top; bottom: parent.bottom }
                width: 252
                radius: NovaTheme.radiusM
                color: appPal.surface
                border.width: 1
                border.color: appPal.outline

                Column {
                    id: navCol
                    anchors.fill: parent
                    anchors.margins: NovaTheme.spacingS
                    spacing: 2

                    Text {
                        x: 6
                        text: "Usage Demos · " + catalog.items.length + " 个"
                        font.family: NovaTheme.fontFamily
                        font.pixelSize: NovaTheme.fontS
                        font.bold: true
                        color: appPal.textColor
                    }
                    Item { width: 1; height: 4 }

                    Flickable {
                        width: navCol.width - 12
                        height: navCol.height - 34
                        contentHeight: navRepeaterCol.height
                        clip: true
                        flickableDirection: Flickable.VerticalFlick

                        Column {
                            id: navRepeaterCol
                            width: parent.width
                            spacing: 2
                            Repeater {
                                id: navRepeater
                                model: catalog.items
                                delegate: NovaBtn {
                                    id: navBtn
                                    required property int index
                                    required property var modelData
                                    width: navRepeaterCol.width
                                    text: navBtn.modelData.name + "  ·  " + navBtn.modelData.sectionCount
                                    variant: "flat"
                                    size: "sm"
                                    dense: true
                                    tint: demoNav.currentIndex === navBtn.index ? appPal.primary : appPal.textMuted
                                    onClicked: demoNav.currentIndex = navBtn.index
                                }
                            }
                        }
                    }
                }
            }

            Rectangle {
                anchors {
                    left: navPane.right; right: parent.right
                    top: parent.top; bottom: parent.bottom
                    leftMargin: NovaTheme.spacingM
                }
                radius: NovaTheme.radiusM
                color: appPal.page
                border.width: 1
                border.color: appPal.outline

                Loader {
                    id: demoLoader
                    objectName: "demoLoader"
                    anchors.fill: parent
                    anchors.margins: 1
                    source: (host.current !== null && host.current.mode === "page") ? host.current.url : ""
                    onLoaded: {
                        if (demoLoader.item !== null && demoLoader.item.hasOwnProperty("pal"))
                            demoLoader.item.pal = appPal
                    }
                }

                Column {
                    anchors.centerIn: parent
                    spacing: NovaTheme.spacingM
                    visible: host.current !== null && host.current.mode === "window"
                    Text {
                        text: "该 demo 为独立 ApplicationWindow 范式"
                        font.family: NovaTheme.fontFamily
                        font.pixelSize: NovaTheme.fontM
                        color: appPal.textColor
                    }
                    NovaBtn {
                        anchors.horizontalCenter: parent.horizontalCenter
                        text: "独立窗口打开"
                        variant: "filled"
                        size: "sm"
                        onClicked: host.openStandalone(host.current.url)
                    }
                }
            }
        }

        // ── 底栏 ─────────────────────────────────────────────
        Rectangle {
            width: parent.width
            height: 32
            radius: NovaTheme.radiusS
            color: appPal.surfaceAlt
            border.width: 1
            border.color: appPal.outline
            Text {
                anchors.fill: parent
                anchors.leftMargin: NovaTheme.spacingM
                anchors.rightMargin: NovaTheme.spacingM
                verticalAlignment: Text.AlignVCenter
                text: "当前：" + (host.current !== null
                      ? (host.current.component + " ↔ " + host.current.quasar + " · " + host.current.sectionCount + " 节")
                      : "(无)")
                    + "  ·  demo.json 约定发现 · Quasar Usage 缓存为上游事实源 · 生成物禁手改"
                font.family: NovaTheme.fontFamily
                font.pixelSize: NovaTheme.fontXS
                color: appPal.textMuted
                elide: Text.ElideRight
            }
        }
    }
}
