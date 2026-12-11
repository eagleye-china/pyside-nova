// src/pyside_nova/qml/Nova/Controls/NovaChip.qml
// NovaChip 标签：filled/outlined/tinted、可选中、可移除、dense（对标 QChip）
// NovaChip —— 标签/片（对标 QChip）
// tint 为基调色（对应 QChip 的 color 属性；QML 中 color 与基类属性冲突故命名 tint）
// filled / outlined / tinted 三形态，支持图标、可选中、可移除
import QtQuick
import Nova.Services
import Nova.Behaviors
import Nova.Design

Rectangle {
    id: root

    // ── 可访问性（WCAG 2.1 AA · 0.16.0）────────────────────────────
    property string a11yLabel: ""
    readonly property bool _a11yActionable: clickable || removable
    Accessible.role: _a11yActionable ? Accessible.Button : Accessible.StaticText
    Accessible.name: a11yLabel !== "" ? a11yLabel : text
    Accessible.checkable: selected
    Accessible.checked: selected
    Accessible.focusable: _a11yActionable && !disable
    Accessible.focused: activeFocus
    activeFocusOnTab: _a11yActionable && !disable
    enabled: !disable
    Keys.onReturnPressed: if (clickable) root.clicked()
    Keys.onEnterPressed: if (clickable) root.clicked()
    Keys.onSpacePressed: if (clickable) root.clicked()
    Keys.onDeletePressed: if (removable) root.removed()

    // ── 槽机制（对标 QChip 默认槽）────────────────────────────
    // 默认子项挂载到标签覆盖层，可在标签之上叠加自定义内容
    default property alias content: extraHost.data

    // ── 内容 ──
    property string text: ""
    property string icon: ""

    // ── 外观 ──
    property bool filled: false
    property bool outlined: false
    property bool dense: false
    property bool selected: false
    property color tint: NovaTheme.primary

    // ── 状态 ──
    property bool clickable: false
    property bool removable: false
    property bool disable: false

    // ── 事件 ──
    signal clicked()
    signal removed()

    readonly property real _h: dense ? 26 : 34
    readonly property color _fg: filled ? "#FFFFFF" : tint

    // hover 输入层→视觉层桥梁：可交互 chip 的两处命中区各开 hoverEnabled，
    // 统一汇到私有 _hovered（`_` 不进冻结面）。反馈语言 = 背景色变（对标 QChip，
    // 与 NovaBtn 同族），不套 Neon——chip 是标签/片，不是离散选择状态指示块。
    readonly property bool _hovered:
        (chipMa.containsMouse || removeMa.containsMouse)
        && (root.clickable || root.removable) && !root.disable

    implicitHeight: _h
    implicitWidth: content.implicitWidth + (dense ? 16 : 22)
    radius: _h / 2
    color: {
        if (outlined)
            return root._hovered ? Qt.rgba(tint.r, tint.g, tint.b, 0.10) : "transparent"
        if (filled)
            return root._hovered
                ? Qt.darker(selected ? Qt.darker(tint, 1.10) : tint, 1.06)
                : (selected ? Qt.darker(tint, 1.10) : tint)
        return Qt.rgba(tint.r, tint.g, tint.b,
                       root._hovered ? (selected ? 0.30 : 0.20)
                                     : (selected ? 0.22 : 0.12))
    }
    Behavior on color { ColorAnimation { duration: 150 } }
    border.width: outlined ? 1.2 : 0
    border.color: tint

    Row {
        id: content
        anchors.centerIn: parent
        spacing: 4

        Text {
            anchors.verticalCenter: parent.verticalCenter
            visible: root.icon !== ""
            text: root.icon
            color: root._fg
            font.pixelSize: root.dense ? 13 : 15
        }
        Text {
            anchors.verticalCenter: parent.verticalCenter
            visible: root.text !== ""
            text: root.text
            color: root._fg
            font.family: NovaTheme.fontFamily
            font.pixelSize: root.dense ? 12 : 13
            font.weight: Font.Medium
        }
        Text {
            anchors.verticalCenter: parent.verticalCenter
            visible: root.removable
            text: "✕"
            color: root._fg
            font.pixelSize: 11
            MouseArea {
                id: removeMa
                anchors.fill: parent
                anchors.margins: -6
                enabled: !root.disable
                hoverEnabled: root.removable && !root.disable
                cursorShape: Qt.PointingHandCursor
                onClicked: root.removed()
            }
        }
    }

    // 默认槽宿主：覆盖层，几何与标签一致
    Item { id: extraHost; anchors.fill: parent }

    MouseArea {
        id: chipMa
        anchors.fill: parent
        enabled: root.clickable && !root.disable
        hoverEnabled: root.clickable && !root.disable
        cursorShape: Qt.PointingHandCursor
        onClicked: root.clicked()
    }
    // 焦点环（键盘模态可见；offset 0 = 贴边环，零尺寸增量）
    NovaFocusRing { target: root; offset: 0 }

}
