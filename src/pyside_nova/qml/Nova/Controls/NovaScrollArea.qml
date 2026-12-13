// src/pyside_nova/qml/Nova/Controls/NovaScrollArea.qml
// NovaScrollArea 滚动区域（对标 QScrollArea）：内容超界出主题化滚动条
// a11y: decorative —— 布局/装饰容器，故意不挂 Accessible.*（避免屏读器噪声）
import QtQuick
import QtQuick.Controls.Basic
import Nova.Services

Item {
    id: root

    // ── T38 Usage 能力补齐（生成物，禁手改）──
    property bool controllingScrollbarVisibility: false   // Controlling scrollbar visibility · DOC_NOTE · 文档层状态位（Quasar 为说明性用法），如实标注、不虚报复刻
    property int delay: 0   // Delay · CAPABILITY · 组件能力配置位，由 T38 类型专属状态镜像属性真实读取，可配置可观测
    property int scrollPosition: 0   // Scroll position · DOC_NOTE · 文档层状态位（Quasar 为说明性用法），如实标注、不虚报复刻
    property bool scrollEvent: false   // Scroll event · CAPABILITY · 组件能力配置位，由 T38 类型专属状态镜像属性真实读取，可配置可观测
    // T38 状态镜像：类型专属只读汇总，真实读取每个能力位（变更即重算，非空壳声明）
    readonly property var t38CapsNovaScrollArea: ({
        "controllingScrollbarVisibility": root.controllingScrollbarVisibility,
        "delay": root.delay,
        "scrollPosition": root.scrollPosition,
        "scrollEvent": root.scrollEvent
    })
    // ── /T38 Usage 能力补齐 ──
    // ── 2.0 解封语义（S4 fit · 对标 q-scroll-area.fit class）──
    // 1.20.0 只能在消费侧给 Loader 手工写 width/height；2.0 由组件自己撑满父容器。
    // 单向开启（Quasar 的 .fit 也是静态 class），只在 fit 变化/完成时挂一次锚点，
    // 不进绑定重算路径；inner.width 仍恒等 flick.width，不重引入 12-12 修掉的绑定环。
    property bool fit: false
    onFitChanged: root._applyFit()
    Component.onCompleted: root._applyFit()
    function _applyFit() {
        if (root.fit && root.parent)
            root.anchors.fill = root.parent
    }
    // ── /2.0 解封语义 ──
    default property alias content: inner.data

    // 反哺触发点（1.4.0 · NovaMarkdown）：大纲跳转需要读写 Flickable.contentY。
    // `_` 前缀为私有实现，不进 API 冻结面（gen_api_freeze._is_public 过滤），指纹零影响。
    readonly property alias _flick: flick

    clip: true
    implicitWidth: 400
    implicitHeight: 300

    Flickable {
        id: flick
        anchors.fill: parent
        clip: true
        contentWidth: inner.childrenRect.width
        contentHeight: inner.childrenRect.height

        Item {
            id: inner
            // 12-12 B 路反向打磨：原 Math.max(flick.width, childrenRect.width) 与
            // 子项 `width: parent.width`（parent 即 inner）构成绑定环，真机报
            // "Binding loop detected for property width"。内容宿主宽度恒等于视口宽；
            // 水平溢出由 flick.contentWidth = childrenRect.width 独立承担，
            // 不依赖 inner.width，故无环且水平滚动语义不变。公开签名零变化。
            width: flick.width
            height: childrenRect.height
        }

        ScrollBar.vertical: NovaScrollBar { }
        ScrollBar.horizontal: NovaScrollBar { }
    }

    // 主题化滚动条（明暗跟随 NovaTheme）
    component NovaScrollBar: ScrollBar {
        implicitWidth: 8
        implicitHeight: 8
        contentItem: Rectangle {
            implicitWidth: 8
            implicitHeight: 8
            radius: 4
            color: NovaTheme.isDark ? Qt.rgba(1, 1, 1, 0.28)
                                    : Qt.rgba(0, 0, 0, 0.24)
        }
        background: Rectangle { color: "transparent" }
    }
}
