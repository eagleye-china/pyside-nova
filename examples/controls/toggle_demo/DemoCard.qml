// examples/controls/toggle_demo/DemoCard.qml
// 画廊卡片：仿 Quasar 文档 doc-card 的「标题 + 说明 + 示例 + 状态行」四段结构。
// 纯布局组件，只用 NovaTheme 令牌；不含业务状态，可复用于任一 controls 画廊。
import QtQuick
import Nova.Services

Rectangle {
    id: card

    default property alias body: bodyCol.data
    property string title: ""
    property string note: ""
    property string status: ""
    // 宿主三象色板；未注入时回落 NovaTheme，保持跨画廊可复用
    property var pal: null

    implicitWidth: 520
    implicitHeight: col.implicitHeight + NovaTheme.spacingM * 2
    width: parent ? parent.width : implicitWidth
    radius: NovaTheme.radiusM
    color: (card.pal ? card.pal.surface : NovaTheme.surface)
    border.width: 1
    border.color: (card.pal ? card.pal.outline : NovaTheme.outline)

    Column {
        id: col
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.top: parent.top
        anchors.margins: NovaTheme.spacingM
        spacing: NovaTheme.spacingS

        Row {
            spacing: NovaTheme.spacingS
            Rectangle {
                width: 4
                height: 18
                radius: 2
                color: (card.pal ? card.pal.primary : NovaTheme.primary)
                anchors.verticalCenter: parent.verticalCenter
            }
            Text {
                text: card.title
                font.family: NovaTheme.fontFamily
                font.pixelSize: NovaTheme.fontM
                font.bold: true
                color: (card.pal ? card.pal.textColor : NovaTheme.textColor)
                anchors.verticalCenter: parent.verticalCenter
            }
        }

        Text {
            visible: card.note !== ""
            width: col.width
            text: card.note
            font.family: NovaTheme.fontFamily
            font.pixelSize: NovaTheme.fontS
            color: (card.pal ? card.pal.textMuted : NovaTheme.textMuted)
            wrapMode: Text.WordWrap
        }

        Column {
            id: bodyCol
            width: col.width
            spacing: 10
        }

        Rectangle {
            visible: card.status !== ""
            width: col.width
            height: statusText.implicitHeight + 12
            radius: NovaTheme.radiusS
            color: (card.pal ? card.pal.surfaceAlt : NovaTheme.surfaceAlt)
            border.width: 1
            border.color: (card.pal ? card.pal.outline : NovaTheme.outline)

            Text {
                id: statusText
                anchors.fill: parent
                anchors.margins: 6
                text: card.status
                font.family: NovaTheme.fontFamily
                font.pixelSize: NovaTheme.fontXS
                color: (card.pal ? card.pal.primaryText : NovaTheme.primaryText)
                wrapMode: Text.WordWrap
            }
        }
    }
}
