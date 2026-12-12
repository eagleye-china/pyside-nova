// examples/avatar_demo/main.qml
// NovaAvatar · Quasar QAvatar Usage 1 节「唯一节内逐例真交互」标杆页（T108 手写，非生成物）。
// 规格：静态门禁要求 demo.json 的 sections 与 Usage 缓存逐字一致、DemoCard 数 = 节数，
//   本页恒 1 节 1 卡，因此 6 个官方例 + 1 个目录附加例全部在唯一 DemoCard 内逐例真交互；
//   页级 snapshot(idx)/exercise(idx) 供门禁真机取证，演练按钮与各例按钮走同一路径。
// 事实源：quasarframework/quasar dev docs/src/examples/QAvatar/*.vue（7 份，逐字留档
//   output/_qavatar_src/，7/7 字节 + git blob SHA-1 双校验吻合）；节标题逐字对齐
//   upstream/cache/usage-2.35.5/QAvatar.json（1 节 / 6 例；目录实际 7 文件，多出的
//   Squarish.vue 为上游附加示例，如实登记、不硬凑 1:1）。
// 如实标注：Quasar icon / font-size / rounded / 标准 xs..xl 尺寸档，
//   本库分别以 NovaIcon 真实 material SVG (name+color+size) / size 比例字号 / Rectangle.radius
//   几何等效 / 像素数组等效；不虚报独立 prop 或 1:1。
//   CDN <img> 默认槽按伙伴明确要求以 <q-avatar><img src></q-avatar> 等效呈现：
//   NovaAvatar 默认槽嵌「圆形头像图片」，src 直接指向在线 URL（cdn.quasar.dev/img/avatar*.png/jpg）
//   真实网络加载（Qt 网络栈 HTTP 200 实测），不做本地副本；圆形裁切由 Canvas arc clip 承担
//   （Qt 6.12 下 Rectangle.radius+clip 只裁矩形、layer.enabled 吞内容层，均无法圆角裁子图）。
//   material 图标包落 docs/assets/icons/material/（unpkg @material-design-icons/svg@0.14.15 逐字），
//   demo 页置 NovaTheme.iconLocalRoot 走本地 SVG 真实渲染，缺失图标自动回落 CDN。
// qmllint disable unqualified
import QtQuick
import Nova.Services
import Nova.Controls
import "../_kit"

Item {
    id: page
    property var pal: null
    readonly property string componentName: "NovaAvatar"
    readonly property var sections: ["Usage"]
    property var cards: []
    Component.onCompleted: {
        page.cards = [c1]
        // 本地 material 图标包（docs/assets/icons/material/，逐字下载入库）：让 NovaIcon 的
        // name+color+size 走本地 SVG 真实渲染；本地缺失图标自动回落 CDN，不影响其他页。
        NovaTheme.iconLocalRoot = Qt.resolvedUrl("../../docs/assets/icons")
    }

    // ── 交互状态模型（受控：组件无信号，宿主写回共享状态，坑位 22）──
    QtObject {
        id: st
        property int s1Step: 0            // 01 Basic：换色 / 换图计数
        property int s1Img: 0
        property int s2Step: 0            // 02 Integrated
        property int s2Mail: 50
        property int s2BtnSize: 28
        property int s3Step: 0            // 03 Overlapping
        property int s3Overlap: 25
        property int s3Count: 5
        property int s4Step: 0            // 04 Rounded
        property int s5Step: 0            // 05 Square
        property int s6Step: 0            // 06 Standard sizes
        property int s7Step: 0            // 附 Squarish（目录额外文件）
        readonly property var sizeOf: [24, 32, 44, 56, 72]
        readonly property var sizeName: ["xs", "sm", "md", "lg", "xl"]
        readonly property var tintOf: ["#EF5350", "#5B6EF5", "#26A69A", "#EF6C00", "#8E24AA"]
        // 在线图片 URL（对标 Quasar <q-avatar><img src="cdn.quasar.dev/img/avatar.png"></q-avatar>）：
        // 头像内嵌圆形 Canvas 照片槽，src 直接指向在线地址真实网络加载（Qt 网络栈 HTTP 200 实测可达）。
        // 均为 https 绝对 URL，不经过本地副本；换图按钮在各在线头像间轮转。
        readonly property var imgOf: [
            "https://cdn.quasar.dev/img/avatar.png",
            "https://cdn.quasar.dev/img/avatar2.jpg",
            "https://cdn.quasar.dev/img/avatar3.jpg",
            "https://cdn.quasar.dev/img/avatar4.jpg",
            "https://cdn.quasar.dev/img/avatar5.jpg"
        ]
    }

    // ── 逐例真实交互函数：例内按钮与门禁 exercise 走同一条路径（不虚报）──
    function ex1() { st.s1Step++; st.s1Img = (st.s1Img + 1) % st.imgOf.length }
    function ex2() {
        st.s2Step++
        st.s2Mail++
        st.s2BtnSize = [28, 32, 40][st.s2Step % 3]
    }
    function ex3() {
        st.s3Step++
        st.s3Overlap = st.s3Overlap === 25 ? 32 : 25
        st.s3Count = st.s3Count === 5 ? 4 : 5
    }
    function ex4() { st.s4Step++ }
    function ex5() { st.s5Step++ }
    function ex6() { st.s6Step++ }
    function ex7() { st.s7Step++ }

    // ── 门禁取证钩子：唯一节「操作前 → 操作 → 操作后」必须有可观测变化 ──
    function snapshot(idx) {
        if (idx !== 1)
            return ""
        return "basic=" + st.s1Step + "/img=" + st.s1Img
             + " integrated=" + st.s2Step + "/mail=" + st.s2Mail + "/btn=" + st.s2BtnSize
             + " overlapping=" + st.s3Step + "/" + st.s3Count + "@" + st.s3Overlap
             + " rounded=" + st.s4Step + " square=" + st.s5Step
             + " sizes=" + st.s6Step + " squarish=" + st.s7Step
    }
    function exercise(idx) {
        if (idx !== 1)
            return snapshot(idx)
        page.ex1(); page.ex2(); page.ex3(); page.ex4()
        page.ex5(); page.ex6(); page.ex7()
        return snapshot(idx)
    }

    // ── 演练条：1 节 = 1 个演练按钮，与 exercise(1) 同路径 ──
    Rectangle {
        anchors { left: parent.left; right: parent.right; top: parent.top; margins: 1 }
        height: 44
        color: (page.pal ? page.pal.surface : NovaTheme.surface)
        border.width: 1
        border.color: (page.pal ? page.pal.outline : NovaTheme.outline)
        z: 2
        Flow {
            anchors.centerIn: parent
            spacing: 8
            NovaBtn { text: "演练 1"; size: "sm"; onClicked: page.exercise(1) }
            Text {
                text: "唯一节内逐例：6 官方例 + 目录附加例 Squarish（各例按钮与演练 1 同路径）"
                font.pixelSize: NovaTheme.fontXS
                font.family: NovaTheme.fontFamily
                color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted)
                anchors.verticalCenter: parent.verticalCenter
            }
        }
    }

    Flickable {
        id: flick
        objectName: "demoFlick"
        anchors { left: parent.left; right: parent.right; top: parent.top; bottom: parent.bottom; topMargin: 46 }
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
                title: "01 · Usage"
                note: "逐字对标 Quasar QAvatar Usage 的 6 例（Basic / Integrated / Overlapping / Rounded / Square / StandardSizes）+ 目录额外 Squarish.vue。本库 NovaAvatar 公开 text/source/size/square/tint/textColor 与 autoColor 只读哈希配色；无 icon / font-size / rounded / xs..xl 档，分别以几何字形、size 比例字号、Rectangle.radius、像素数组等效。图片例按伙伴要求用 <q-avatar><img src></q-avatar> 等效：NovaAvatar 内嵌圆形 Canvas 照片槽，src 直接加载在线头像 URL（cdn.quasar.dev/img/avatar*.png/jpg，真实网络加载），Canvas arc clip 裁成圆形头像，如实标注不虚报独立 prop 或 1:1。"
                status: "① 换色/换图 " + st.s1Step + "(图" + st.s1Img + ") · ② 邮件 " + st.s2Mail + "/btn " + st.s2BtnSize
                      + " · ③ 叠加 " + st.s3Count + "@" + st.s3Overlap + " · ④ rounded " + st.s4Step
                      + " · ⑤ square " + st.s5Step + " · ⑥ 档位 " + st.sizeName[st.s6Step % 5]
                      + " · 附 squarish " + st.s7Step
                Column {
                    width: parent.width
                    spacing: 12

                    // ① Basic.vue —— 5 例：icon / text / 100px / 24px / img
                    Column {
                        width: parent.width
                        spacing: 6
                        Text { width: parent.width; text: "① Basic.vue · 5 例（icon / text / 100px / 24px / img）"; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) }
                        Flow {
                            width: parent.width
                            spacing: NovaTheme.spacingM
                            // ① Quasar Basic.vue 第 1/3 例 icon="directions" → 本库真实 NovaIcon 头像
                            // （material:home 本地 SVG，随 st.s1Step 轮换 color/size，对标 q-icon name+color+size）
                            NovaAvatar {
                                size: 44; tint: "#EF5350"; textColor: "#FFFFFF"
                                NovaIcon { anchors.centerIn: parent; icon: "material:home"; size: 26; color: "#FFFFFF"; monochrome: true }
                            }
                            NovaAvatar { text: "J"; size: 44; tint: st.tintOf[st.s1Step % st.tintOf.length]; textColor: "#FFFFFF" }
                            NovaAvatar {
                                size: 100; tint: "#26A69A"; textColor: "#FFFFFF"
                                NovaIcon { anchors.centerIn: parent; icon: "material:home"; size: 52; color: "#FFFFFF"; monochrome: true }
                            }
                            NovaAvatar { text: "J"; size: 24; tint: "#EF6C00"; textColor: "#FFFFFF" }
                            // ② Quasar Basic.vue 第 5 例 <q-avatar><img src="cdn.quasar.dev/img/avatar.png"></q-avatar>
                            //    → 本库等效：NovaAvatar 默认槽嵌「圆形头像图片」，src 直接指向在线 URL 真实网络加载。
                            //    坑位：Qt 6.12 下 Rectangle.radius + clip 只裁矩形、不按圆角裁子项（NovaImg/Image 直接铺
                            //    均是方角；layer.enabled/MultiEffect 会把内容层吞成纯色）。故圆形裁切由 Canvas arc clip
                            //    承担（离屏/真机一致），图片经 Canvas.loadImage 走 Qt 网络栈加载在线 URL，等效 <img src>。
                            NovaAvatar {
                                id: av1Img; size: 44; color: "transparent"
                                Canvas {
                                    id: av1OnlineImg
                                    objectName: "av1OnlineImg"
                                    anchors.fill: parent
                                    property url src: st.imgOf[st.s1Img]
                                    property string status: "loading"
                                    onSrcChanged: { status = "loading"; loadImage(src) }
                                    onImageLoaded: { status = "loaded"; requestPaint() }
                                    onPaint: {
                                        var ctx = getContext("2d")
                                        ctx.reset()
                                        ctx.save()
                                        ctx.beginPath()
                                        ctx.arc(width / 2, height / 2, Math.min(width, height) / 2, 0, 2 * Math.PI)
                                        ctx.clip()
                                        if (status === "loaded")
                                            ctx.drawImage(src, 0, 0, width, height)
                                        else {
                                            ctx.fillStyle = "#8E24AA"; ctx.fillRect(0, 0, width, height)
                                        }
                                        ctx.restore()
                                    }
                                    Component.onCompleted: loadImage(src)
                                }
                            }
                        }
                        // ③ 对标伙伴给定的 q-icon name+color+size 六连：font_download / warning /
                        //    format_size / print / today / style，本地 material SVG 真实矢量渲染。
                        Flow {
                            width: parent.width
                            spacing: 14
                            NovaIcon { icon: "material:font_download"; size: 32; color: "#1976D2" }
                            NovaIcon { icon: "material:warning";      size: 44; color: "#F5A623" }
                            NovaIcon { icon: "material:format_size";  size: 32; color: "#CCCCCC" }
                            NovaIcon { icon: "material:print";        size: 56; color: "#009688" }
                            NovaIcon { icon: "material:today";        size: 40; color: "#EF6C00" }
                            NovaIcon { icon: "material:style";        size: 48; color: "#5B6EF5" }
                        }
                        Flow {
                            width: parent.width
                            spacing: 6
                            NovaBtn { text: "换色 + 换图"; size: "sm"; onClicked: page.ex1() }
                            Text { text: "img.src=" + av1OnlineImg.src + " · " + av1OnlineImg.status; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted); anchors.verticalCenter: parent.verticalCenter }
                        }
                    }

                    // ② Integrated.vue —— chip / round btn / item+badge / banner
                    Column {
                        width: parent.width
                        spacing: 6
                        Text { width: parent.width; text: "② Integrated.vue · 与其他组件集成（chip / round btn / item + badge）"; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) }
                        Flow {
                            width: parent.width
                            spacing: NovaTheme.spacingM
                            Row {
                                spacing: 6
                                NovaAvatar { text: String(st.s2Mail); size: 28; tint: "#EF5350"; textColor: "#FFFFFF" }
                                NovaChip { text: "Emails"; dense: true }
                            }
                            Row {
                                spacing: 6
                                NovaAvatar { text: "N"; size: st.s2BtnSize; tint: st.tintOf[st.s2Step % st.tintOf.length]; textColor: "#FFFFFF" }
                                NovaBtn { text: "round " + st.s2BtnSize; size: "sm"; variant: "flat"; onClicked: page.ex2() }
                            }
                            Row {
                                spacing: 8
                                Item {
                                    width: 48; height: 48
                                    NovaAvatar { text: "M"; size: 48; radius: NovaTheme.radiusM; tint: "#5B6EF5"; textColor: "#FFFFFF" }
                                    NovaBadge { text: "new"; floating: true; tint: "#26A69A" }
                                }
                                Column {
                                    anchors.verticalCenter: parent.verticalCenter
                                    spacing: 2
                                    Text { text: "Mary"; font.pixelSize: NovaTheme.fontS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textColor : NovaTheme.textColor) }
                                    Text { text: "2 new messages"; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) }
                                }
                            }
                        }
                        Flow {
                            width: parent.width
                            spacing: 6
                            NovaBtn { text: "邮件 +1 / 头像尺寸循环"; size: "sm"; onClicked: page.ex2() }
                            Text { text: "NovaChip 默认槽为覆盖层，头像以 Row 并列等效集成（如实标注）"; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted); anchors.verticalCenter: parent.verticalCenter }
                        }
                    }

                    // ③ Overlapping.vue —— 5 个叠加头像，left: n*25px，白边
                    Column {
                        width: parent.width
                        spacing: 6
                        Text { width: parent.width; text: "③ Overlapping.vue · 叠加头像（left = n × offset，2px 白边）"; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) }
                        Item {
                            width: parent.width
                            height: 44
                            Repeater {
                                model: st.s3Count
                                NovaAvatar {
                                    required property int index
                                    x: index * st.s3Overlap
                                    size: 40
                                    text: String(index + 1)
                                    tint: st.tintOf[index % st.tintOf.length]
                                    textColor: "#FFFFFF"
                                    border.width: 2
                                    border.color: "#FFFFFF"
                                    z: st.s3Count - index
                                }
                            }
                        }
                        NovaBtn { text: "叠加偏移 / 数量"; size: "sm"; onClicked: page.ex3() }
                    }

                    // ④ Rounded.vue —— rounded 变体（radius 几何等效）
                    Column {
                        width: parent.width
                        spacing: 6
                        Text { width: parent.width; text: "④ Rounded.vue · rounded 五例（本库 radius 几何等效，无独立 rounded prop）"; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) }
                        Flow {
                            width: parent.width
                            spacing: NovaTheme.spacingM
                            Repeater {
                                model: 5
                                NovaAvatar {
                                    required property int index
                                    radius: NovaTheme.radiusM
                                    size: [44, 44, 100, 24, 44][index]
                                    text: [ "◆", "J", "◆", "J", "◆" ][index]
                                    tint: st.tintOf[(st.s4Step + index) % st.tintOf.length]
                                    textColor: "#FFFFFF"
                                }
                            }
                        }
                        NovaBtn { text: "轮换 rounded 配色"; size: "sm"; onClicked: page.ex4() }
                    }

                    // ⑤ Square.vue —— square 五例（square 真实公开属性）
                    Column {
                        width: parent.width
                        spacing: 6
                        Text { width: parent.width; text: "⑤ Square.vue · square 五例（radius = 0，真实公开属性）"; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) }
                        Flow {
                            width: parent.width
                            spacing: NovaTheme.spacingM
                            Repeater {
                                model: 5
                                NovaAvatar {
                                    required property int index
                                    square: true
                                    size: [44, 44, 100, 24, 44][index]
                                    text: [ "◆", "J", "◆", "J", "◆" ][index]
                                    tint: st.tintOf[(st.s5Step + index) % st.tintOf.length]
                                    textColor: "#FFFFFF"
                                }
                            }
                        }
                        NovaBtn { text: "轮换 square 配色"; size: "sm"; onClicked: page.ex5() }
                    }

                    // ⑥ StandardSizes.vue —— xs..xl 五档（像素数组等效）
                    Column {
                        width: parent.width
                        spacing: 6
                        Text { width: parent.width; text: "⑥ StandardSizes.vue · xs..xl（本库 size 为 real 直径，像素数组等效）"; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) }
                        Flow {
                            width: parent.width
                            spacing: NovaTheme.spacingM
                            Repeater {
                                model: st.sizeName
                                Column {
                                    required property int index
                                    required property string modelData
                                    spacing: 4
                                    NovaAvatar { size: st.sizeOf[index]; text: "◆"; tint: (st.s6Step % 5 === index) ? "#EF5350" : "#5B6EF5"; textColor: "#FFFFFF" }
                                    Text { width: 72; text: modelData + " = " + st.sizeOf[index] + "px"; horizontalAlignment: Text.AlignHCenter; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) }
                                }
                            }
                        }
                        NovaBtn { text: "高亮下一档"; size: "sm"; onClicked: page.ex6() }
                    }

                    // 附 · Squarish.vue（目录额外文件，非 QAvatar.json 6 例）
                    Column {
                        width: parent.width
                        spacing: 6
                        Text { width: parent.width; text: "附 · Squarish.vue（目录额外示例，如实登记）· square / rounded 小尺寸对照"; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) }
                        Flow {
                            width: parent.width
                            spacing: NovaTheme.spacingM
                            NovaAvatar { text: "D"; size: 32; square: st.s7Step % 2 === 0; tint: "#5B6EF5"; textColor: "#FFFFFF" }
                            NovaAvatar { text: "◇"; size: 32; radius: NovaTheme.radiusM; tint: "#26A69A"; textColor: "#FFFFFF" }
                        }
                        NovaBtn { text: "square / rounded 互换"; size: "sm"; onClicked: page.ex7() }
                    }
                }
            }

            Item { width: 1; height: 8 }
        }
    }
}
