// src/pyside_nova/qml/Nova/Controls/NovaHeader.qml
// NovaHeader 顶部应用栏：NovaLayout 四象限之顶栏，tint 基调色 + 默认槽，高度隐式 56（对标 QHeader）
// NovaHeader —— 顶部应用栏（对标 QHeader）
// 用法：作为 NovaLayout 直接子项声明即自动安置到顶部；默认底色 primary，字色用 NovaTheme.textOnPrimary
// a11y: decorative —— 布局/装饰容器，故意不挂 Accessible.*（避免屏读器噪声）
import QtQuick
import Nova.Services

Rectangle {
    id: root

    default property alias content: body.data

    // 基调色（约定命名 tint），默认品牌主色
    property color tint: NovaTheme.primary
    // 文字建议色（跟随 tint 铺满与否由使用者决定）
    readonly property color contentColor: NovaTheme.textOnPrimary

    // ── 2.0 解封语义（S2 elevated / S6 bg）──
    // 1.20.0 的 elevated 渐变是组件内部固定渲染，不可关不可配；2.0 恢复为公开语义位。
    // bg 为 Quasar 语义色名（bg-secondary / bg-black / bg-cyan-8…），由 NovaTheme
    // 单例解析；空则沿用 tint。解析只读静态 switch，不引入重绘或绑定环。
    property bool elevated: false
    property string bg: ""

    implicitHeight: 56
    height: implicitHeight
    color: root.bg !== "" ? NovaTheme.semanticBg(root.bg) : tint

    Item {
        id: body
        anchors.fill: parent
    }

    // 12-12 反向打磨：Quasar `q-header elevated` 是组件自带的语义，旧实现只给 tint、
    // 没有任何投影，Usage 里 header 与内容交界因此缺一条阴影带（截图实测 Quasar dark
    // 下是约 20px 的亮叠加渐变）。这里补在内部渲染，公开签名逐字不变；明暗两态
    // 分别取亮/暗叠加，避免 light 主题上出现反常白条。
    Rectangle {
        visible: root.elevated
        anchors.top: root.bottom
        anchors.left: root.left
        anchors.right: root.right
        height: 20
        gradient: Gradient {
            GradientStop { position: 0.0; color: NovaTheme.isDark ? Qt.rgba(1, 1, 1, 0.22) : Qt.rgba(0, 0, 0, 0.20) }
            GradientStop { position: 1.0; color: NovaTheme.isDark ? Qt.rgba(1, 1, 1, 0) : Qt.rgba(0, 0, 0, 0) }
        }
    }
}
