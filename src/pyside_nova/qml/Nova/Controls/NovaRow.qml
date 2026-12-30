// src/pyside_nova/qml/Nova/Controls/NovaRow.qml
// NovaRow 栅格行：12 栅格水平排布 + wrap 换行 + justify/align 对齐，与 NovaCol 配合使用（对标 Quasar Flex row）
// NovaRow —— 栅格行（对标 Quasar row + q-gutter + justify-*/items-* 工具类）
// 用法：子项用 NovaCol（cols 1~12 占栅格数）；普通子项按自身 width 排布。
//       justify: start|center|end|between；align: top|center|bottom；wrap 换行。
//       宽度变化 / 子项增删 / NovaCol.cols 变化时自动重排
// a11y: decorative —— 布局/装饰容器，故意不挂 Accessible.*（避免屏读器噪声）
import QtQuick
import Nova.Services

Item {
    id: root

    // 默认槽即 Item.data：子项（NovaCol / 普通元素）由 relayout() 定位

    property real spacing: NovaTheme.spacingM
    property string justify: "start"   // start | center | end | between
    property string align: "top"       // top | center | bottom
    property bool wrap: false

    // 12-30 Dogfooding 反向打磨（私有实现，公开签名零变化）：
    // ① 响应式属性 spacing/justify/align/wrap 运行时变更须触发重排；
    // ② 子项几何/可见性异步确定（如 NovaCardSection 内容撑开 NovaCol 高度）时须回流重排，
    //    否则行高滞留在 Component.onCompleted 时的 0 值，后续内容被同容器覆盖。
    property var _boundChildren: []

    function _bindChildren() {
        const live = []
        for (let i = 0; i < children.length; i++) {
            const c = children[i]
            if (c instanceof Repeater)
                continue
            live.push(c)
            if (_boundChildren.indexOf(c) === -1) {
                c.widthChanged.connect(relayout)
                c.heightChanged.connect(relayout)
                c.implicitWidthChanged.connect(relayout)
                c.implicitHeightChanged.connect(relayout)
                c.visibleChanged.connect(relayout)
            }
        }
        _boundChildren = live
    }

    onWidthChanged: relayout()
    onChildrenChanged: { _bindChildren(); relayout() }
    onSpacingChanged: relayout()
    onJustifyChanged: relayout()
    onAlignChanged: relayout()
    onWrapChanged: relayout()
    Component.onCompleted: { _bindChildren(); relayout() }

    function relayout() {
        const items = []
        for (let i = 0; i < children.length; i++) {
            const child = children[i]
            if (child instanceof Repeater)
                continue
            items.push(child)
        }
        if (items.length === 0) {
            implicitWidth = 0
            implicitHeight = 0
            return
        }

        // 分行
        const lines = [ [] ]
        const lineWidths = [ 0 ]
        const lineHeights = [ 0 ]
        let x = 0
        for (let j = 0; j < items.length; j++) {
            const it = items[j]
            const w = it.width
            if (root.wrap && x > 0 && x + w > root.width) {
                lines.push([])
                lineWidths.push(0)
                lineHeights.push(0)
                x = 0
            }
            const cur = lines.length - 1
            lines[cur].push(it)
            lineWidths[cur] += w
            lineHeights[cur] = Math.max(lineHeights[cur], it.height > 0 ? it.height : it.implicitHeight)
            x += w + root.spacing
        }

        // 逐行排布
        let y = 0
        let maxLineWidth = 0
        for (let l = 0; l < lines.length; l++) {
            const line = lines[l]
            const n = line.length
            if (n === 0)
                continue
            const sumW = lineWidths[l]
            maxLineWidth = Math.max(maxLineWidth, sumW + root.spacing * (n - 1))
            let startX = 0
            let gap = root.spacing
            if (justify === "center")
                startX = (root.width - sumW - gap * (n - 1)) / 2
            else if (justify === "end")
                startX = root.width - sumW - gap * (n - 1)
            else if (justify === "between" && n > 1)
                gap = (root.width - sumW) / (n - 1)

            let cx = startX
            for (let k = 0; k < n; k++) {
                const c = line[k]
                const ch = c.height > 0 ? c.height : c.implicitHeight
                const off = (c instanceof NovaCol) ? root.width * c.offset / 12 : 0
                c.x = Math.round(cx + off)
                if (align === "center")
                    c.y = Math.round(y + (lineHeights[l] - ch) / 2)
                else if (align === "bottom")
                    c.y = Math.round(y + lineHeights[l] - ch)
                else
                    c.y = y
                cx += off + c.width + gap
            }
            y += lineHeights[l] + (l < lines.length - 1 ? root.spacing : 0)
        }
        implicitHeight = Math.max(y, 0)
        implicitWidth = Math.max(maxLineWidth, 0)
    }
}
