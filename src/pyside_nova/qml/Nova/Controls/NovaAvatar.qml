// src/pyside_nova/qml/Nova/Controls/NovaAvatar.qml
// NovaAvatar 头像：文字哈希自动配色 / 图片 / square / size 可调（对标 QAvatar）
// NovaAvatar —— 头像（对标 QAvatar）
// 文字头像（按内容自动配色）/ emoji / 图片三态
import QtQuick
import Nova.Services

Rectangle {
    id: root

    // ── 可访问性（WCAG 2.1 AA · 0.16.0）────────────────────────────
    property string a11yLabel: ""            // 可读名覆盖（aria-label 等价）
    Accessible.role: Accessible.Graphic
    Accessible.name: a11yLabel !== "" ? a11yLabel : text

    // ── 槽机制（对标 QAvatar 默认槽）──────────────────────────
    // 默认子项挂载到覆盖层，可在头像之上叠加自定义内容
    default property alias content: extraHost.data

    property string text: ""
    property url source: ""
    property real size: 44
    property bool square: false
    property color tint: root.autoColor   // 基调色（QML 中 color 与基类属性冲突故命名 tint）
    property color textColor: "#FFFFFF"

    // 按文本内容 hash 自动选色
    readonly property color autoColor: {
        var palette = ["#EF5350", "#5B6EF5", "#26A69A", "#EF6C00",
                       "#8E24AA", "#00897B", "#D81B60", "#6D4C41"]
        var s = text.length > 0 ? text : "?"
        var h = 0
        for (let i = 0; i < s.length; ++i)
            h = (h * 31 + s.charCodeAt(i)) % 997
        return palette[h % palette.length]
    }

    width: size
    height: size
    radius: square ? NovaTheme.radiusM : size / 2
    color: root._hasImage ? "transparent" : tint
    clip: root._hasImage   // 仅图片模式裁剪圆角，避免裁掉挂载的 NovaBadge

    readonly property bool _hasImage: root.source.toString() !== ""

    Text {
        anchors.centerIn: parent
        visible: !root._hasImage && root.text !== ""
        text: root.text
        color: root.textColor
        font.family: NovaTheme.fontFamily
        font.pixelSize: root.size * 0.42
        font.bold: true
    }

    // ── 12-12 B 路反向打磨：source 模式组件层圆形裁切 ──
    // Quasar QDrawer · Header picture 用 <q-avatar><img src="..."></q-avatar> 装在线头像。
    // Qt 6.12 下 Rectangle.radius + clip 只按矩形裁子项，Image 铺满会呈方角；
    // layer.enabled / MultiEffect 会把内容层吞成纯色。改为私有 Canvas 圆裁
    // （与 avatar_demo 同法），仅动内部渲染 + `_` 私有成员，公开签名零变化。
    onSourceChanged: {
        photo._status = "loading"
        photo._requested = ""
        if (root._hasImage) {
            photo._requested = root.source.toString()
            photo.loadImage(root.source)
        }
        photo.requestPaint()
    }
    onSquareChanged: photo.requestPaint()
    // 12-12 二次打磨：旧实现 onSourceChanged 与 onCompleted 各调一次 loadImage，
    // 同一在线 URL 发两份请求；Usage 页 12 个配方并发时会把 CDN 请求排队到十几秒后，
    // 头像长时间停在占位圆。私有 _requested 守卫，只发一次。
    Component.onCompleted: {
        if (root._hasImage && photo._requested !== root.source.toString()) {
            photo._requested = root.source.toString()
            photo.loadImage(root.source)
        }
    }

    Canvas {
        id: photo
        anchors.fill: parent
        visible: root._hasImage
        property string _status: "loading"
        property string _requested: ""
        onWidthChanged: requestPaint()
        onHeightChanged: requestPaint()
        onImageLoaded: { photo._status = "loaded"; requestPaint() }
        onPaint: {
            var ctx = getContext("2d")
            ctx.reset()
            ctx.save()
            ctx.beginPath()
            if (root.square) {
                // square 走圆角矩形路径（与 Rectangle.radius 几何等效）
                let w = width, h = height
                let r = Math.min(NovaTheme.radiusM, Math.min(w, h) / 2)
                ctx.moveTo(r, 0)
                ctx.lineTo(w - r, 0); ctx.quadraticCurveTo(w, 0, w, r)
                ctx.lineTo(w, h - r); ctx.quadraticCurveTo(w, h, w - r, h)
                ctx.lineTo(r, h); ctx.quadraticCurveTo(0, h, 0, h - r)
                ctx.lineTo(0, r); ctx.quadraticCurveTo(0, 0, r, 0)
            } else {
                ctx.arc(width / 2, height / 2, Math.min(width, height) / 2, 0, 2 * Math.PI)
            }
            ctx.clip()
            if (photo._status === "loaded")
                ctx.drawImage(root.source, 0, 0, width, height)
            else {
                ctx.fillStyle = NovaTheme.outline.toString()
                ctx.fillRect(0, 0, width, height)
            }
            ctx.restore()
        }
    }

    // 默认槽宿主：覆盖层，几何与头像一致（NovaBadge 等子项仍可正常吸附角标）
    Item { id: extraHost; anchors.fill: parent }
}
