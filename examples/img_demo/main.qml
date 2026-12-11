// examples/img_demo/main.qml
// NovaImg · Quasar QImg Usage 8 节「真交互」标杆页（T98 手写，非生成物）。
// 规格：每节 = 真实 NovaImg 实例 + 可操作控件（按钮/分段/滑块/右键）+ 可见状态反馈，
//       并接 loaded()/errored() 等信号；页级 snapshot(idx)/exercise(idx) 供门禁真机取证。
// 对标口径：Qt Quick 无 CSS filter / srcset / 浏览器原生右键菜单，相关节用等效交互
//       演示并在说明里如实标注，不虚报 1:1 视觉复刻。
// 图源口径（T98b）：8 节全部使用真实 Lorem Picsum URL（https://picsum.photos/...），
//       无任何本地占位图；Basic 逐字对标 Quasar Basic.vue 的 '?t=' + Math.random()。
// qmllint disable unqualified missing-property
import QtQuick
import Nova.Services
import Nova.Controls
import Nova.Orbit 1.0
import "../_kit"

Item {
    id: page
    property var pal: null
    readonly property string componentName: "NovaImg"
    readonly property var sections: [
        "Basic", "Aspect ratio", "Captions", "Image style", "Fit mode",
        "Loading states", "Responsive", "No native context menu"
    ]
    property var cards: []
    Component.onCompleted: page.cards = [c1, c2, c3, c4, c5, c6, c7, c8]

    // ── 交互状态模型（受控：组件只发信号，宿主写回共享状态）─────────
    QtObject {
        id: st
        // ── 真实 picsum URL（T98b：按 CSA 要求删除本地 PNG，全程联网）──
        // 逐字对标 Quasar Basic.vue：const url = ref('https://picsum.photos/500/300')
        readonly property string baseUrl: "https://picsum.photos/500/300"
        // 固定图：/id/{n}/{w}/{h} 恒定返回同一张（实测 302 → fastly，QML 自动跟随 302）
        readonly property string picA: "https://picsum.photos/id/1015/500/300"
        readonly property string picB: "https://picsum.photos/id/1016/500/300"
        readonly property string picC: "https://picsum.photos/id/1018/500/300"
        readonly property string picD: "https://picsum.photos/id/1024/500/300"
        readonly property string picPlaceholder: "https://picsum.photos/id/237/160/100?blur=2"
        readonly property string picError: "https://picsum.photos/id/237/160/100?grayscale"
        // 坏 URL：实测 HTTP 404，用于 ErrorState 触发 errored() 与 error 插槽
        readonly property string badUrl: "https://picsum.photos/500/300/this-does-not-exist"

        // ① 请求 url：初始不带 ?t=（逐字对标 Vue 的 ref 初始值），直接绑 NovaImg.src
        property string imageUrl: baseUrl
        property int refreshCount: 0
        property string lastQuery: "—"
        property string lastEvent: "等待操作"
        property int loadCount: 0
        property int errorCount: 0

        // 03 Caption.vue 的四档位置：absolute-bottom / -top / -bottom-right / -full
        readonly property var captionPositions: ["bottom", "top", "bottom-right", "full"]
        property int captionIdx: 0

        // 06 LoadingState.vue：5 张 loading 变体共用同一个 url
        property url loadingUrl: baseUrl
        property bool placeholderVisible: false
        property int toggleCount: 0

        readonly property var ratioOptions: [1, 4 / 3, 16 / 9]
        property int ratioIdx: 2
        property real ratio: 16 / 9

        property string captionPos: "bottom"
        readonly property var styleNames: ["none", "sepia", "rounded"]
        property int styleIdx: 0
        property string styleMode: "none"

        readonly property var fitNames: ["cover", "fill", "contain", "none", "scale-down"]
        property int fitIdx: 0
        property string fit: "cover"

        readonly property var loadModes: ["normal", "broken", "slow", "placeholder"]
        property int loadModeIdx: 0
        property string loadMode: "normal"
        property url loadSrc: picA

        property real boxWidth: 320
        property string menuChoice: "—"
        property int menuIdx: 0
        property bool menuVisible: false

        function setLoadMode(mode) {
            loadMode = mode
            slowTimer.stop()
            if (mode === "normal")
                loadSrc = picA
            else if (mode === "broken")
                loadSrc = badUrl
            else if (mode === "placeholder")
                loadSrc = ""
            else {
                loadSrc = ""
                slowTimer.restart()
            }
        }
    }

    Timer {
        id: slowTimer
        interval: 1200
        onTriggered: st.loadSrc = st.picA
    }

    // 命名槽（对标 QImg 的 loading / error 插槽）
    Component {
        id: loadSlotComp
        Rectangle {
            anchors.fill: parent
            color: Qt.rgba(0.05, 0.08, 0.16, 0.72)
            Text {
                anchors.centerIn: parent
                text: "自定义 loading 插槽 · 1.2s 后加载完成"
                color: "#E6ECFF"
                font.pixelSize: NovaTheme.fontS
            }
        }
    }
    Component {
        id: textLoadSlot
        Rectangle {
            anchors.fill: parent
            color: Qt.rgba(0.05, 0.08, 0.16, 0.72)
            Text {
                anchors.centerIn: parent
                text: "Loading..."
                color: "#FFFFFF"
                font.pixelSize: NovaTheme.fontM
            }
        }
    }
    Component {
        id: gearLoadSlot
        Rectangle {
            anchors.fill: parent
            color: Qt.rgba(0.05, 0.08, 0.16, 0.72)
            Rectangle {
                width: 26
                height: 26
                radius: 13
                anchors.centerIn: parent
                color: "transparent"
                border.width: 4
                border.color: "#FFFFFF"
                RotationAnimation on rotation {
                    from: 0
                    to: 360
                    duration: 900
                    loops: Animation.Infinite
                    running: true
                }
            }
        }
    }
    Component {
        id: errSlotComp
        Rectangle {
            anchors.fill: parent
            color: Qt.rgba(0.35, 0.08, 0.10, 0.78)
            Text {
                anchors.centerIn: parent
                text: "自定义 error 插槽 · 资源不存在"
                color: "#FFF0F0"
                font.pixelSize: NovaTheme.fontS
            }
        }
    }

    // 逐字对标 Quasar QImg Basic.vue：
    //   const url = ref('https://picsum.photos/500/300')
    //   function refresh() { url.value = 'https://picsum.photos/500/300?t=' + Math.random() }
    // picsum.photos/500/300 是 302 网关：每次请求随机抽一个图片 id 并跳到 fastly CDN。
    // '?t=' + Math.random() 改变 URL → QML Image 不命中缓存 → 重新联网请求 →
    // 网关再抽一次 → 画面真换一张图。QML Image 联网实测（offscreen）：初次 Ready
    // 500x300，换 ?t= 三次 loads 1→2→3→4，零错误零噪声、SSL/302 全通。
    function refresh() {
        st.refreshCount++
        st.lastQuery = Math.random().toString()
        st.imageUrl = st.baseUrl + "?t=" + st.lastQuery
        // 对标 LoadingState.vue：5 张 loading 变体共用同一个 url，一起重载
        st.loadingUrl = st.imageUrl
    }

    function togglePlaceholder() {
        st.placeholderVisible = !st.placeholderVisible
        st.toggleCount++
    }

    // ── 门禁取证钩子：每节「操作前 → 操作 → 操作后」必须有可观测变化 ──
    function snapshot(idx) {
        switch (idx) {
        case 1: return "refresh=" + st.refreshCount + "/t=" + st.lastQuery + "/url=" + st.imageUrl
        case 2: return "ratio=" + st.ratio.toFixed(4)
        case 3: return "caption=" + st.captionPos
        case 4: return "style=" + st.styleMode
        case 5: return "fit=" + st.fit
        case 6: return "load=" + st.loadMode + "/ok=" + st.loadCount + "/err=" + st.errorCount
        case 7: return "width=" + Math.round(st.boxWidth)
        case 8: return "menu=" + st.menuChoice
        default: return ""
        }
    }

    function exercise(idx) {
        switch (idx) {
        case 1:
            refresh()
            break
        case 2:
            st.ratioIdx = (st.ratioIdx + 1) % 3
            st.ratio = st.ratioOptions[st.ratioIdx]
            break
        case 3:
            st.captionIdx = (st.captionIdx + 1) % 4
            st.captionPos = st.captionPositions[st.captionIdx]
            break
        case 4:
            st.styleIdx = (st.styleIdx + 1) % 3
            st.styleMode = st.styleNames[st.styleIdx]
            break
        case 5:
            st.fitIdx = (st.fitIdx + 1) % 5
            st.fit = st.fitNames[st.fitIdx]
            break
        case 6:
            st.loadModeIdx = (st.loadModeIdx + 1) % 4
            st.setLoadMode(st.loadModes[st.loadModeIdx])
            break
        case 7:
            st.boxWidth = st.boxWidth >= 480 ? 160 : st.boxWidth + 60
            break
        case 8:
            st.menuIdx = (st.menuIdx + 1) % 3
            st.menuChoice = ["—", "复制链接", "保存图片"][st.menuIdx]
            st.menuVisible = true
            break
        }
    }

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

            // 01 · Basic —— 对标 Quasar refresh()：同一 URL + "?t=" + Math.random()
            DemoCard {
                id: c1
                pal: page.pal
                title: "01 · Basic"
                note: "逐字对标 Quasar Basic.vue：const url = ref('https://picsum.photos/500/300')；function refresh() { url.value = 'https://picsum.photos/500/300?t=' + Math.random() }。点击 CHANGE IMAGE 改变 ?t= → QML Image 重新联网请求 → picsum 302 网关随机抽一张新图 → 画面真换一张。图源为真实 Lorem Picsum，无任何本地占位图。"
                status: "refresh=" + st.refreshCount + " · t=" + st.lastQuery + " · " + st.lastEvent + " · loaded=" + st.loadCount + " / errored=" + st.errorCount
                Column {
                    width: parent.width
                    spacing: 10

                    // ── 主视觉：大图 + 醒目的换图状态 ──
                    Row {
                        width: parent.width
                        spacing: 14

                        Rectangle {
                            id: heroFrame
                            width: 360
                            height: 230
                            radius: NovaTheme.radiusS
                            color: (page.pal ? page.pal.surfaceAlt : NovaTheme.surfaceAlt)
                            border.width: 1
                            border.color: (page.pal ? page.pal.outline : NovaTheme.outline)
                            clip: true

                            NovaImg {
                                id: basicImg
                                anchors.fill: parent
                                anchors.margins: 4
                                src: st.imageUrl
                                fit: "cover"
                                onLoaded: { st.loadCount++; st.lastEvent = "loaded() 触发（换图完成）" }
                                onErrored: { st.errorCount++; st.lastEvent = "errored() 触发" }
                            }
                        }

                        Column {
                            width: parent.width - heroFrame.width - parent.spacing
                            spacing: 8
                            Text {
                                width: parent.width
                                text: "CHANGE IMAGE  →  动态切换图片"
                                font.pixelSize: NovaTheme.fontS
                                color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted)
                            }
                            Text {
                                width: parent.width
                                wrapMode: Text.WordWrap
                                text: "已换图 " + st.refreshCount + " 次"
                                font.pixelSize: NovaTheme.fontXL
                                font.bold: true
                                color: (page.pal ? page.pal.primary : NovaTheme.primary)
                            }
                            Text {
                                width: parent.width
                                wrapMode: Text.WordWrap
                                text: "每次点击重新请求 picsum，302 网关随机抽一张新图。"
                                font.pixelSize: NovaTheme.fontXS
                                color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted)
                            }
                            Text {
                                width: parent.width
                                wrapMode: Text.WordWrap
                                text: "当前 url：" + st.imageUrl
                                font.pixelSize: NovaTheme.fontXS
                                color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted)
                            }
                        }
                    }

                    Flow {
                        width: parent.width
                        spacing: 8
                        NovaBtn {
                            id: changeImageBtn
                            text: "Change image"
                            onClicked: page.refresh()
                        }
                        NovaBtn {
                            text: "重置计数"
                            variant: "flat"
                            size: "sm"
                            onClicked: {
                                st.loadCount = 0
                                st.errorCount = 0
                                st.lastEvent = "计数已重置"
                            }
                        }
                    }
                }
            }

            // 02 · Aspect ratio —— 对标 Ratio.vue 三图并排（16/9、1、4/3）
            DemoCard {
                id: c2
                pal: page.pal
                title: "02 · Aspect ratio"
                note: "逐字对标 Quasar Ratio.vue：三张并排 q-img 分别 :ratio=16/9、1、4/3，各带 Ratio 标签。下方附加「切换主展示」控件用于观察 ratio 改变 implicitHeight（官方为静态对照，附加交互便于取证）。"
                status: "主展示 ratio = " + st.ratio.toFixed(3) + " · 派生高度 = " + Math.round(ratioMain.height) + "px · 官方三图 16/9 / 1 / 4/3"
                Column {
                    width: parent.width
                    spacing: 8
                    Flow {
                        width: parent.width
                        spacing: 12
                        Column {
                            spacing: 4
                            Text { text: "Ratio: 16/9"; font.pixelSize: NovaTheme.fontXS; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) }
                            NovaImg { width: 150; ratio: 16 / 9; src: st.picA; fit: "cover" }
                        }
                        Column {
                            spacing: 4
                            Text { text: "Ratio: 1"; font.pixelSize: NovaTheme.fontXS; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) }
                            NovaImg { width: 150; ratio: 1; src: st.picA; fit: "cover" }
                        }
                        Column {
                            spacing: 4
                            Text { text: "Ratio: 4/3"; font.pixelSize: NovaTheme.fontXS; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) }
                            NovaImg { width: 150; ratio: 4 / 3; src: st.picA; fit: "cover" }
                        }
                    }
                    NovaImg {
                        id: ratioMain
                        width: 280
                        src: st.picA
                        ratio: st.ratio
                        fit: "cover"
                    }
                    Row {
                        spacing: 8
                        NovaBtn { text: "1:1"; size: "sm"; onClicked: { st.ratioIdx = 0; st.ratio = st.ratioOptions[0] } }
                        NovaBtn { text: "4:3"; size: "sm"; onClicked: { st.ratioIdx = 1; st.ratio = st.ratioOptions[1] } }
                        NovaBtn { text: "16:9"; size: "sm"; onClicked: { st.ratioIdx = 2; st.ratio = st.ratioOptions[2] } }
                    }
                }
            }

            // 03 · Captions —— 对标 Caption.vue 四个 absolute-* 位置
            DemoCard {
                id: c3
                pal: page.pal
                title: "03 · Captions"
                note: "逐字对标 Quasar Caption.vue：四张图 caption 分别在 absolute-bottom / absolute-top / absolute-bottom-right / absolute-full（居中）。QML 用 default slot 的 x/y/width/height 复现；如实标注 NovaImg.captions 是 T38 状态镜像位、无内置渲染。下方附加分段控件切换主展示位置。"
                status: "主展示位置 = " + st.captionPos + " · 官方四档 bottom / top / bottom-right / full"
                Column {
                    width: parent.width
                    spacing: 8
                    Flow {
                        width: parent.width
                        spacing: 10
                        NovaImg {
                            width: 150; height: 105
                            src: st.picB; fit: "cover"
                            Rectangle {
                                width: parent.width; height: 26; y: parent.height - height
                                color: Qt.rgba(0.04, 0.06, 0.12, 0.66)
                                Text { anchors.centerIn: parent; text: "Caption"; color: "#FFFFFF"; font.pixelSize: NovaTheme.fontXS }
                            }
                        }
                        NovaImg {
                            width: 150; height: 105
                            src: st.picB; fit: "cover"
                            Rectangle {
                                width: parent.width; height: 26; y: 0
                                color: Qt.rgba(0.04, 0.06, 0.12, 0.66)
                                Text { anchors.centerIn: parent; text: "Caption"; color: "#FFFFFF"; font.pixelSize: NovaTheme.fontXS }
                            }
                        }
                        NovaImg {
                            width: 150; height: 105
                            src: st.picB; fit: "cover"
                            Rectangle {
                                width: 84; height: 26; x: parent.width - width; y: parent.height - height
                                color: Qt.rgba(0.04, 0.06, 0.12, 0.66)
                                Text { anchors.centerIn: parent; text: "Caption"; color: "#FFFFFF"; font.pixelSize: NovaTheme.fontXS }
                            }
                        }
                        NovaImg {
                            width: 150; height: 105
                            src: st.picB; fit: "cover"
                            Rectangle {
                                anchors.fill: parent
                                color: Qt.rgba(0.04, 0.06, 0.12, 0.48)
                                Text { anchors.centerIn: parent; text: "Caption"; color: "#FFFFFF"; font.pixelSize: NovaTheme.fontS }
                            }
                        }
                    }
                    NovaImg {
                        width: 240; height: 130
                        src: st.picB; fit: "cover"
                        Rectangle {
                            width: st.captionPos === "bottom-right" ? 90 : (st.captionPos === "full" ? parent.width : parent.width)
                            height: st.captionPos === "full" ? parent.height : 28
                            x: st.captionPos === "bottom-right" ? parent.width - width : 0
                            y: (st.captionPos === "top" || st.captionPos === "full") ? 0 : parent.height - height
                            color: Qt.rgba(0.04, 0.06, 0.12, 0.66)
                            Text { anchors.centerIn: parent; text: "Caption"; color: "#FFFFFF"; font.pixelSize: NovaTheme.fontXS }
                        }
                    }
                    NovaSegmented {
                        width: 400
                        size: "sm"
                        modelValue: st.captionPos
                        options: [
                            { label: "bottom", value: "bottom" },
                            { label: "top", value: "top" },
                            { label: "bottom-right", value: "bottom-right" },
                            { label: "full", value: "full" }
                        ]
                        a11yLabel: "Caption 位置"
                        onValueChanged: (v) => {
                            st.captionPos = v
                            st.captionIdx = Math.max(0, st.captionPositions.indexOf(v))
                        }
                    }
                }
            }

            // 04 · Image style —— 对标 CustomImageStyle.vue
            DemoCard {
                id: c4
                pal: page.pal
                title: "04 · Image style"
                note: "逐字对标 Quasar CustomImageStyle.vue：img-class + CSS filter: blur(1px) sepia() + rounded-borders + absolute-bottom caption。如实标注 QML 无 CSS filter、NovaImg 无 img-class/img-style 通道，blur 未复刻；以赭色叠层近似 sepia、圆角容器近似 rounded（组件打磨挂账项 F-06）。"
                status: "风格 = " + st.styleMode + " · sepia=叠层近似 / rounded=圆角容器 / blur=未复刻"
                Column {
                    width: parent.width
                    spacing: 8
                    Rectangle {
                        width: 300
                        height: 170
                        radius: st.styleMode === "rounded" ? 12 : 0
                        color: (page.pal ? page.pal.surfaceAlt : NovaTheme.surfaceAlt)
                        clip: true
                        NovaImg {
                            anchors.fill: parent
                            src: st.picA
                            fit: "cover"
                        }
                        Rectangle {
                            anchors.fill: parent
                            visible: st.styleMode === "sepia"
                            color: Qt.rgba(0.68, 0.46, 0.14, 0.32)
                        }
                        Rectangle {
                            width: parent.width; height: 28; y: parent.height - height
                            color: Qt.rgba(0.04, 0.06, 0.12, 0.66)
                            Text { anchors.centerIn: parent; text: "Caption"; color: "#FFFFFF"; font.pixelSize: NovaTheme.fontXS }
                        }
                    }
                    NovaSegmented {
                        width: 320
                        size: "sm"
                        modelValue: st.styleMode
                        options: [
                            { label: "原图", value: "none" },
                            { label: "Sepia", value: "sepia" },
                            { label: "Rounded", value: "rounded" }
                        ]
                        a11yLabel: "图片风格"
                        onValueChanged: (v) => {
                            st.styleMode = v
                            st.styleIdx = Math.max(0, st.styleNames.indexOf(v))
                        }
                    }
                }
            }

            // 05 · Fit mode —— 对标 FitModes.vue v-for 五图并排
            DemoCard {
                id: c5
                pal: page.pal
                title: "05 · Fit mode"
                note: "逐字对标 Quasar FitModes.vue：v-for 遍历 ['cover','fill','contain','none','scale-down'] 五张并排图，各带模式名 caption。如实标注 NovaImg._fitMode() 中 scale-down 与 contain 同映射 Image.PreserveAspectFit，QML 无 scale-down 枚举、视觉无区分（挂账项 F-05）。下方附加分段控件实时切换主展示。"
                status: "主展示 fit = " + st.fit + " · 官方五档 cover / fill / contain / none / scale-down"
                Column {
                    width: parent.width
                    spacing: 8
                    Flow {
                        width: parent.width
                        spacing: 8
                        Repeater {
                            model: ["cover", "fill", "contain", "none", "scale-down"]
                            NovaImg {
                                width: 128; height: 90
                                src: st.picD
                                fit: modelData
                                Rectangle {
                                    width: parent.width; height: 22; y: parent.height - height
                                    color: Qt.rgba(0.04, 0.06, 0.12, 0.66)
                                    Text { anchors.centerIn: parent; text: modelData; color: "#FFFFFF"; font.pixelSize: NovaTheme.fontXS }
                                }
                            }
                        }
                    }
                    NovaImg {
                        width: 300; height: 140
                        src: st.picD
                        fit: st.fit
                    }
                    NovaSegmented {
                        width: 460
                        size: "sm"
                        modelValue: st.fit
                        options: [
                            { label: "cover", value: "cover" },
                            { label: "fill", value: "fill" },
                            { label: "contain", value: "contain" },
                            { label: "none", value: "none" },
                            { label: "scale-down", value: "scale-down" }
                        ]
                        a11yLabel: "图片填充模式"
                        onValueChanged: (v) => {
                            st.fit = v
                            st.fitIdx = Math.max(0, st.fitNames.indexOf(v))
                        }
                    }
                }
            }

            // 06 · Loading states —— 对标官方 3 个示例（8 个 q-img 变体）
            DemoCard {
                id: c6
                pal: page.pal
                title: "06 · Loading states"
                note: "逐字对标 Quasar 三份示例：ErrorState.vue（坏图 + #error 插槽 / error-src + 插槽）、LoadingState.vue（5 张 loading 变体：spinner-color red、primary+82px、#loading 文本、spinner-gears、spinner-ios + 文本，共用 url 与 Change image refresh）、PlaceholderSrc.vue（Toggle + v-if + placeholder-src base64）。真联网口径：坏 URL 为 picsum 404 地址，placeholder / error 用 picsum 固定小图（blur / grayscale），慢加载用 1.2s Timer。"
                status: "refresh=" + st.refreshCount + " · toggle=" + st.toggleCount + " · 组件 status=" + loadImg.status + " · loaded=" + st.loadCount + " / errored=" + st.errorCount
                Column {
                    width: parent.width
                    spacing: 8
                    Text { text: "① ErrorState.vue · 两张坏图 + error 插槽 / error-src"; font.pixelSize: NovaTheme.fontS; color: (page.pal ? page.pal.textColor : NovaTheme.textColor) }
                    Flow {
                        width: parent.width
                        spacing: 10
                        NovaImg {
                            width: 150; height: 100
                            src: st.badUrl
                            Rectangle {
                                anchors.fill: parent
                                color: Qt.rgba(0.75, 0.15, 0.18, 0.92)
                                Text { anchors.centerIn: parent; text: "Cannot load image"; color: "#FFFFFF"; font.pixelSize: NovaTheme.fontXS }
                            }
                        }
                        NovaImg {
                            width: 150; height: 100
                            src: st.badUrl
                            errorSrc: st.picError
                            Rectangle {
                                anchors.fill: parent
                                color: Qt.rgba(0.04, 0.06, 0.12, 0.55)
                                Text { anchors.centerIn: parent; text: "Error encountered"; color: "#FFFFFF"; font.pixelSize: NovaTheme.fontXS }
                            }
                        }
                    }
                    Text { text: "② LoadingState.vue · Change image 触发 5 张变体重新加载"; font.pixelSize: NovaTheme.fontS; color: (page.pal ? page.pal.textColor : NovaTheme.textColor) }
                    NovaBtn { text: "Change image"; size: "sm"; onClicked: page.refresh() }
                    Flow {
                        width: parent.width
                        spacing: 8
                        NovaImg { width: 110; height: 90; src: st.loadingUrl; spinnerTint: "#EF4444" }
                        NovaImg { width: 110; height: 90; src: st.loadingUrl; spinnerTint: (page.pal ? page.pal.primary : NovaTheme.primary); spinnerSize: 82 }
                        NovaImg { width: 110; height: 90; src: st.loadingUrl; loadingSlot: textLoadSlot; noSpinner: true }
                        NovaImg { width: 110; height: 90; src: st.loadingUrl; loadingSlot: gearLoadSlot; noSpinner: true }
                        NovaImg { width: 110; height: 90; src: st.loadingUrl; loadingSlot: loadSlotComp; noSpinner: true }
                    }
                    Text { text: "③ PlaceholderSrc.vue · Toggle + v-if + placeholder-src"; font.pixelSize: NovaTheme.fontS; color: (page.pal ? page.pal.textColor : NovaTheme.textColor) }
                    Row {
                        spacing: 8
                        NovaBtn { text: "Toggle"; size: "sm"; onClicked: page.togglePlaceholder() }
                        Text { text: "url = " + (st.placeholderVisible ? "picsum 固定图" : "null"); font.pixelSize: NovaTheme.fontXS; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) }
                    }
                    NovaImg {
                        width: 150
                        ratio: 1
                        visible: st.placeholderVisible
                        src: st.picA
                        placeholderSrc: st.picPlaceholder
                    }
                    Text { text: "④ 附加：四态切换（正常 / 坏 URL / 慢加载 / 占位）"; font.pixelSize: NovaTheme.fontXS; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) }
                    NovaImg {
                        id: loadImg
                        width: 150; height: 100
                        src: st.loadSrc
                        placeholderSrc: st.picPlaceholder
                        errorSrc: st.picError
                        loadingSlot: loadSlotComp
                        errorSlot: errSlotComp
                        onLoaded: st.loadCount++
                        onErrored: st.errorCount++
                    }
                    Flow {
                        width: parent.width
                        spacing: 8
                        NovaBtn { text: "正常图"; size: "sm"; onClicked: st.setLoadMode("normal") }
                        NovaBtn { id: badUrlBtn; text: "坏 URL"; size: "sm"; onClicked: st.setLoadMode("broken") }
                        NovaBtn { text: "慢加载"; size: "sm"; onClicked: st.setLoadMode("slow") }
                        NovaBtn { text: "占位图"; size: "sm"; onClicked: st.setLoadMode("placeholder") }
                    }
                }
            }

            // 07 · Responsive —— 对标 Responsive.vue 两图 srcset / srcset+sizes
            DemoCard {
                id: c7
                pal: page.pal
                title: "07 · Responsive"
                note: "逐字对标 Quasar Responsive.vue：两张并排图分别带 srcset（4 档 300w/2x/3x/4x）与 srcset + sizes（400w/800w/1200w/1600w 断点），各带 caption。如实标注 QML Image 无 srcset/sizes 语义（组件源码已声明不适用）；等效演示 = 按容器宽度向 picsum 请求不同尺寸的真实图，并附 NovaSlider 实时改宽度。"
                status: "容器宽 = " + Math.round(st.boxWidth) + "px · 请求 " + Math.round(st.boxWidth) + "x300 真图" + " · srcset/sizes 不适用（等效演示）"
                Column {
                    width: parent.width
                    spacing: 8
                    Flow {
                        width: parent.width
                        spacing: 10
                        NovaImg {
                            width: 150; height: 100
                            src: st.picA; fit: "cover"
                            Rectangle {
                                width: parent.width; height: 24; y: parent.height - height
                                color: Qt.rgba(0.04, 0.06, 0.12, 0.66)
                                Text { anchors.centerIn: parent; text: "With srcset (等效)"; color: "#FFFFFF"; font.pixelSize: NovaTheme.fontXS }
                            }
                        }
                        NovaImg {
                            width: 150; height: 100
                            src: st.picC; fit: "cover"
                            Rectangle {
                                width: parent.width; height: 24; y: parent.height - height
                                color: Qt.rgba(0.04, 0.06, 0.12, 0.66)
                                Text { anchors.centerIn: parent; text: "srcset & sizes (等效)"; color: "#FFFFFF"; font.pixelSize: NovaTheme.fontXS }
                            }
                        }
                    }
                    NovaSlider {
                        width: 360; height: 44
                        min: 160; max: 480; step: 20
                        modelValue: 320
                        a11yLabel: "容器宽度"
                        onValueChanged: (v) => st.boxWidth = Number(v)
                    }
                    NovaImg {
                        width: st.boxWidth; height: 130
                        // 等效 srcset：按容器宽度向 picsum 请求不同尺寸的真实图
                        src: "https://picsum.photos/id/237/" + Math.round(st.boxWidth) + "/300"
                        fit: "cover"
                    }
                }
            }

            // 08 · No native context menu —— 对标 ContextMenu.vue 四图
            DemoCard {
                id: c8
                pal: page.pal
                title: "08 · No native context menu"
                note: "逐字对标 Quasar ContextMenu.vue：四张 q-img 均带 no-native-menu，前三张 caption 在 bottom / top / bottom-right，第四张叠 q-icon info + tooltip。如实标注 QML 无浏览器原生图片右键菜单（组件源码已声明不适用）；等效演示 = MouseArea 接管右键弹出自定义菜单，点击菜单项写回状态。"
                status: "菜单 = " + (st.menuVisible ? "已弹出" : "未弹出") + " · 选择 = " + st.menuChoice + " · no-native-menu 不适用（等效）"
                Column {
                    width: parent.width
                    spacing: 8
                    Flow {
                        width: parent.width
                        spacing: 10
                        NovaImg {
                            width: 150; height: 100
                            src: st.picB; fit: "cover"
                            Rectangle {
                                width: parent.width; height: 24; y: parent.height - height
                                color: Qt.rgba(0.04, 0.06, 0.12, 0.66)
                                Text { anchors.centerIn: parent; text: "Caption (bottom)"; color: "#FFFFFF"; font.pixelSize: NovaTheme.fontXS }
                            }
                        }
                        NovaImg {
                            width: 150; height: 100
                            src: st.picB; fit: "cover"
                            Rectangle {
                                width: parent.width; height: 24; y: 0
                                color: Qt.rgba(0.04, 0.06, 0.12, 0.66)
                                Text { anchors.centerIn: parent; text: "Caption (top)"; color: "#FFFFFF"; font.pixelSize: NovaTheme.fontXS }
                            }
                        }
                        NovaImg {
                            width: 150; height: 100
                            src: st.picB; fit: "cover"
                            Rectangle {
                                width: 96; height: 24; x: parent.width - width; y: parent.height - height
                                color: Qt.rgba(0.04, 0.06, 0.12, 0.66)
                                Text { anchors.centerIn: parent; text: "Caption"; color: "#FFFFFF"; font.pixelSize: NovaTheme.fontXS }
                            }
                        }
                        NovaImg {
                            width: 150; height: 100
                            src: st.picB; fit: "cover"
                            Rectangle {
                                x: 8; y: 8; width: 26; height: 26; radius: 13
                                color: Qt.rgba(0.04, 0.06, 0.12, 0.66)
                                Text { anchors.centerIn: parent; text: "i"; color: "#FFFFFF"; font.bold: true }
                                MouseArea {
                                    anchors.fill: parent
                                    hoverEnabled: true
                                    onEntered: tip.visible = true
                                    onExited: tip.visible = false
                                }
                                Rectangle {
                                    id: tip
                                    visible: false
                                    x: 30; y: 0; width: 62; height: 22; radius: 4
                                    color: Qt.rgba(0.04, 0.06, 0.12, 0.88)
                                    Text { anchors.centerIn: parent; text: "Tooltip"; color: "#FFFFFF"; font.pixelSize: NovaTheme.fontXS }
                                }
                            }
                        }
                    }
                    Item {
                        width: 240; height: 120
                        NovaImg {
                            anchors.fill: parent
                            src: st.picB
                            fit: "cover"
                        }
                        MouseArea {
                            anchors.fill: parent
                            acceptedButtons: Qt.RightButton
                            onClicked: { st.menuVisible = true; st.menuChoice = "—" }
                        }
                        Rectangle {
                            visible: st.menuVisible
                            x: 108; y: 10; width: 122; height: 74; radius: 6
                            color: (page.pal ? page.pal.surface : NovaTheme.surface)
                            border.width: 1
                            border.color: (page.pal ? page.pal.outline : NovaTheme.outline)
                            Column {
                                anchors.fill: parent
                                anchors.margins: 6
                                spacing: 4
                                NovaBtn {
                                    width: parent.width; text: "复制链接"; size: "sm"
                                    onClicked: { st.menuChoice = "复制链接"; st.menuVisible = false }
                                }
                                NovaBtn {
                                    width: parent.width; text: "保存图片"; size: "sm"
                                    onClicked: { st.menuChoice = "保存图片"; st.menuVisible = false }
                                }
                            }
                        }
                    }
                    NovaBtn {
                        text: "模拟右键（离屏可点）"; size: "sm"; variant: "flat"
                        onClicked: { st.menuVisible = true; st.menuChoice = "—" }
                    }
                }
            }

            Item { width: 1; height: 8 }
        }
    }
}
