// examples/_kit/DemoPalette.qml
// Usage 画廊共享三象应用色板（demo 层，非库令牌）。
// 由 examples/controls/toggle_demo/main.qml 的 appPal 提升为共享 kit，逐值不变：
// 亮/暗取 NovaTheme 明暗面，深空取 nova-ndd MDD-Studio 立项书 :root（青光主色 + 紫罗兰补光）。
// 库 NovaTheme 表面组是 1.18.0 冻结只读令牌、只有明/暗二态，故应用色板下沉宿主，
// 经 NovaTheme.setBrand / setDark 同步库组件色相与明暗（nova-forge prescript 既定架构）。
import QtQuick

QtObject {
    id: pal
    property string mode: "light"

    readonly property var boards: ({
        light: {
            page: "#F2F4F7", surface: "#FFFFFF", surfaceAlt: "#F7F8FA",
            outline: "#E3E5EB", textColor: "#1F2128", textMuted: "#6E7380",
            primary: "#5B6EF5", secondary: "#26A69A", accent: "#FF7043",
            positive: "#22C55E", negative: "#EF4444", warning: "#F59E0B", info: "#38BDF8",
            outlineStrong: "#C7CBD6", primaryText: "#5B6EF5", accentText: "#FF7043"
        },
        deepspace: {
            page: "#070B18", surface: "#111932", surfaceAlt: "#16204A",
            outline: "#23305E", textColor: "#E6ECFF", textMuted: "#93A4D4",
            primary: "#38E8FF", secondary: "#00B4D8", accent: "#FFC145",
            positive: "#3EE6A8", negative: "#FF5F7A", warning: "#FFC145", info: "#38E8FF",
            outlineStrong: "#3C5090", primaryText: "#38E8FF", accentText: "#FFC145"
        },
        dark: {
            page: "#121216", surface: "#1C1C21", surfaceAlt: "#25252C",
            outline: "#38383F", textColor: "#E9EAEF", textMuted: "#9DA0AB",
            primary: "#5B6EF5", secondary: "#26A69A", accent: "#FF7043",
            positive: "#22C55E", negative: "#EF4444", warning: "#F59E0B", info: "#38BDF8",
            outlineStrong: "#56565E", primaryText: "#8FA0FF", accentText: "#FF9B7A"
        }
    })
    readonly property var cur: boards[mode] !== undefined ? boards[mode] : boards.light

    readonly property color page: cur.page
    readonly property color surface: cur.surface
    readonly property color surfaceAlt: cur.surfaceAlt
    readonly property color outline: cur.outline
    readonly property color textColor: cur.textColor
    readonly property color textMuted: cur.textMuted
    readonly property color primary: cur.primary
    readonly property color secondary: cur.secondary
    readonly property color accent: cur.accent
    readonly property color positive: cur.positive
    readonly property color negative: cur.negative
    readonly property color warning: cur.warning
    readonly property color info: cur.info
    readonly property color outlineStrong: cur.outlineStrong
    readonly property color primaryText: cur.primaryText
    readonly property color accentText: cur.accentText
}
