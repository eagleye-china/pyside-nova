// examples/controls/carousel_usage_demo/main.qml
// NovaCarousel · Quasar v2.36.0 Carousel Usage 完现演示（pyside-nova 真实组件，非自绘替身）
//
// 法源（官方 tag quasar-v2.36.0，逐值核对）：
//   docs/src/pages/vue-components/carousel.md                 Usage 章节
//   docs/src/examples/QCarousel/Basic.vue                     Basic（4 图标页 + 长 lorem + glossy q-btn-toggle）
//   docs/src/examples/QCarousel/CustomNavigation.vue          bg-primary text-white / height 300px / 黄色 home 导航
//   docs/src/examples/QCarousel/ImageSlides.vue               官方 4 图 + arrows navigation infinite
//   ui/src/components/carousel/QCarousel.sass                 .q-carousel 默认 height:400px / background:#fff
//   ui/src/components/btn-toggle/QBtnToggle.js                toggleColor 默认 primary
//   ui/src/css/core/helpers.sass                              .glossy 渐变精确值 / .rounded-borders
//   ui/src/css/variables.sass                                 $primary #1976D2 / $yellow #ffeb3b
//                                                             $generic-border-radius 4px / $button-font-size 14px
//                                                             $carousel-arrow-icon-font-size 28px
//   ui/src/components/carousel/QCarousel.json/.js            control-type 默认 flat、导航 lens 图标、inactive opacity .7
//
// 精确值口径：$primary #1976D2 / $yellow #ffeb3b / .q-carousel 400px（Custom navigation 显式 300px）/
//             .q-carousel__slide padding 16（padding prop 时左右上下 60）/ .rounded-borders 4 /
//             q-icon 56px / .q-mt-md 16 / 正文 14px / 箭头 28px / 控件 white flat / glossy 4 stop 渐变。
// 跨端对照：HarmonyOS/Nova-ArkUI/entry/src/main/ets/pages/CarouselDemo.ets（同一份官方图标与图片资源）。
// 等价替代（如实）：Quasar 的 scale/fade CSS 转场由 NovaCarousel 滑动过渡替代；控件层因 NovaCarousel 内置
//             filled 圆钮与 Quasar flat 白色 chevron 不同，本演示页按官方 CSS 复刻箭头/导航，核心滑动与
//             modelValue/goTo 仍由 NovaCarousel 承载；键盘 tablist 无障碍导航未复刻。
import QtQuick
import Nova.Services
import Nova.Controls

Window {
    id: win
    width: 490
    height: demoWindowHeight
    visible: true
    title: "NovaCarousel · Quasar Carousel Usage 完现（pyside-nova）"
    color: "#F5F5F5"          // 文档站示例容器外底色（近似）

    // ── 官方精确值 ────────────────────────────────────────────────
    readonly property color quasarPrimary: "#1976D2"   // $primary（variables.sass）
    readonly property color quasarYellow: "#ffeb3b"    // $yellow（variables.sass）
    readonly property color quasarWhite: "#FFFFFF"     // text-white / .q-carousel bg
    readonly property color quasarInk: "#212121"       // 正文 rgba(0,0,0,.87)
    readonly property color quasarMuted: "#757575"
    readonly property color quasarBorder: "#E0E0E0"
    readonly property color quasarPage: "#F5F5F5"
    readonly property int carouselHeight: 400          // .q-carousel { height: 400px }
    readonly property int navHeight: 300               // CustomNavigation height="300px"
    readonly property int corner: 4                   // $generic-border-radius
    readonly property string fontCN: "Microsoft YaHei"
    readonly property string lorem: "Lorem ipsum dolor, sit amet consectetur adipisicing elit. Itaque voluptatem totam, architecto cupiditate officia rerum, error dignissimos praesentium libero ab nemo provident incidunt ducimus iusto perferendis porro earum. Totam, numquam?"
    readonly property string shortLorem: "Lorem ipsum dolor, sit amet consectetur adipisicing elit. Itaque voluptatem totam, architecto cupiditate officia rerum, error dignissimos praesentium libero ab nemo."

    property int basicIndex: 0
    property int primaryIndex: 0
    property int mediaIndex: 0

    // .glossy = linear-gradient(to bottom, rgba(#fff,.3), rgba(#fff,0) 50%,
    //                          rgba(#000,.12) 51%, rgba(#000,.04))
    Component {
        id: glossyOverlay
        Rectangle {
            anchors.fill: parent
            gradient: Gradient {
                GradientStop { position: 0.00; color: "#4DFFFFFF" }  // rgba(255,255,255,.30)
                GradientStop { position: 0.50; color: "#00FFFFFF" }  // rgba(255,255,255,0) 50%
                GradientStop { position: 0.51; color: "#1F000000" }  // rgba(0,0,0,.12) 51%
                GradientStop { position: 1.00; color: "#0A000000" }  // rgba(0,0,0,.04)
            }
        }
    }

    Flickable {
        anchors.fill: parent
        contentWidth: col.width
        contentHeight: col.height + 24
        clip: true
        flickableDirection: Flickable.VerticalFlick

        Column {
            id: col
            x: 16                     // .q-pa-md = 16
            y: 8
            width: win.width - 32
            spacing: 14               // 示例之间的文档站留白

            Text {
                width: parent.width
                text: "QCarousel · Usage 完现（pyside-nova · NovaCarousel）"
                font.pixelSize: 20
                font.bold: true
                font.family: "Arial"   // offscreen 下微软雅黑首字母 Q 落 .notdef 方框，改用 Arial（中文由 Qt 字体回退）
                color: win.quasarInk
                wrapMode: Text.WordWrap
            }
            Text {
                text: "法源：Quasar v2.36.0 · Vue Components / Carousel / Usage"
                font.pixelSize: 12
                font.family: win.fontCN
                color: win.quasarMuted
            }

            // ── Usage · Basic ─────────────────────────────────────────
            // Basic.vue：无 arrows / navigation，靠 q-btn-toggle glossy 控制 model。
            Text { text: "Basic"; font.pixelSize: 18; font.bold: true; font.family: win.fontCN; color: win.quasarInk }
            Rectangle {
                width: parent.width
                height: win.carouselHeight      // 官方 .q-carousel 默认 400px
                radius: win.corner              // .rounded-borders
                color: win.quasarWhite          // .q-carousel background-color:#fff
                border.width: 1
                border.color: win.quasarBorder  // 文档站示例容器描边（近似）
                clip: true

                NovaCarousel {
                    id: basic
                    anchors.fill: parent
                    modelValue: win.basicIndex
                    animated: true
                    transitionDuration: 300
                    controlTint: win.quasarPrimary   // control-color="primary"
                    onUpdateModelValue: function (name) { win.basicIndex = Number(name) }

                    NovaCarouselSlide {
                        name: "0"
                        Column {
                            anchors.centerIn: parent      // column no-wrap flex-center
                            width: parent.width
                            spacing: 16                  // .q-mt-md
                            NovaIcon { anchors.horizontalCenter: parent.horizontalCenter; icon: "img:" + Qt.resolvedUrl("assets/blue/style.svg"); size: 56; monochrome: false }
                            Text { width: parent.width; text: win.lorem; font.pixelSize: 14; font.family: win.fontCN; color: win.quasarInk; wrapMode: Text.WordWrap; horizontalAlignment: Text.AlignHCenter }
                        }
                    }
                    NovaCarouselSlide {
                        name: "1"
                        Column {
                            anchors.centerIn: parent
                            width: parent.width
                            spacing: 16
                            NovaIcon { anchors.horizontalCenter: parent.horizontalCenter; icon: "img:" + Qt.resolvedUrl("assets/blue/live_tv.svg"); size: 56; monochrome: false }
                            Text { width: parent.width; text: win.lorem; font.pixelSize: 14; font.family: win.fontCN; color: win.quasarInk; wrapMode: Text.WordWrap; horizontalAlignment: Text.AlignHCenter }
                        }
                    }
                    NovaCarouselSlide {
                        name: "2"
                        Column {
                            anchors.centerIn: parent
                            width: parent.width
                            spacing: 16
                            NovaIcon { anchors.horizontalCenter: parent.horizontalCenter; icon: "img:" + Qt.resolvedUrl("assets/blue/layers.svg"); size: 56; monochrome: false }
                            Text { width: parent.width; text: win.lorem; font.pixelSize: 14; font.family: win.fontCN; color: win.quasarInk; wrapMode: Text.WordWrap; horizontalAlignment: Text.AlignHCenter }
                        }
                    }
                    NovaCarouselSlide {
                        name: "3"
                        Column {
                            anchors.centerIn: parent
                            width: parent.width
                            spacing: 16
                            NovaIcon { anchors.horizontalCenter: parent.horizontalCenter; icon: "img:" + Qt.resolvedUrl("assets/blue/terrain.svg"); size: 56; monochrome: false }
                            Text { width: parent.width; text: win.lorem; font.pixelSize: 14; font.family: win.fontCN; color: win.quasarInk; wrapMode: Text.WordWrap; horizontalAlignment: Text.AlignHCenter }
                        }
                    }
                }
            }
            // q-btn-toggle glossy：toggleColor=primary，未选中沿用默认浅灰；整组叠官方 glossy 渐变
            Row {
                anchors.horizontalCenter: parent.horizontalCenter   // row justify-center
                spacing: 0                                        // q-btn-group 连体
                Repeater {
                    model: 4
                    Rectangle {
                        required property int index
                        width: 54
                        height: 36
                        color: win.basicIndex === index ? win.quasarPrimary : win.quasarPage
                        border.width: 1
                        border.color: win.quasarBorder
                        Loader { anchors.fill: parent; sourceComponent: glossyOverlay }
                        Text {
                            anchors.centerIn: parent
                            text: index + 1
                            font.pixelSize: 14            // $button-font-size
                            font.family: win.fontCN
                            color: win.basicIndex === index ? win.quasarWhite : win.quasarInk
                        }
                        MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: basic.goTo(index, true) }
                    }
                }
            }

            // ── Usage · Custom navigation（bg-primary text-white，明确背景色）──
            // CustomNavigation.vue：height 300px / control-color white / navigation / padding / arrows
            // / navigation-icon slot（active 黄色 home，其余白色 lens，inactive opacity .7）
            Text { text: "Custom navigation · bg-primary"; font.pixelSize: 18; font.bold: true; font.family: win.fontCN; color: win.quasarInk }
            Rectangle {
                width: parent.width
                height: win.navHeight
                radius: win.corner
                color: win.quasarPrimary       // bg-primary = var(--q-primary) = #1976D2
                clip: true

                NovaCarousel {
                    id: primary
                    anchors.fill: parent
                    modelValue: win.primaryIndex
                    animated: true
                    transitionDuration: 300
                    padding: true
                    onUpdateModelValue: function (name) { win.primaryIndex = Number(name) }

                    NovaCarouselSlide {
                        name: "0"
                        Column {
                            anchors.centerIn: parent
                            width: parent.width - 120     // padding prop → 左右各 60
                            spacing: 16
                            NovaIcon { anchors.horizontalCenter: parent.horizontalCenter; icon: "img:" + Qt.resolvedUrl("assets/white/style.svg"); size: 56; monochrome: false }
                            Text { width: parent.width; text: win.shortLorem; font.pixelSize: 14; font.family: win.fontCN; color: win.quasarWhite; wrapMode: Text.WordWrap; horizontalAlignment: Text.AlignHCenter }
                        }
                    }
                    NovaCarouselSlide {
                        name: "1"
                        Column {
                            anchors.centerIn: parent
                            width: parent.width - 120
                            spacing: 16
                            NovaIcon { anchors.horizontalCenter: parent.horizontalCenter; icon: "img:" + Qt.resolvedUrl("assets/white/live_tv.svg"); size: 56; monochrome: false }
                            Text { width: parent.width; text: win.shortLorem; font.pixelSize: 14; font.family: win.fontCN; color: win.quasarWhite; wrapMode: Text.WordWrap; horizontalAlignment: Text.AlignHCenter }
                        }
                    }
                    NovaCarouselSlide {
                        name: "2"
                        Column {
                            anchors.centerIn: parent
                            width: parent.width - 120
                            spacing: 16
                            NovaIcon { anchors.horizontalCenter: parent.horizontalCenter; icon: "img:" + Qt.resolvedUrl("assets/white/layers.svg"); size: 56; monochrome: false }
                            Text { width: parent.width; text: win.shortLorem; font.pixelSize: 14; font.family: win.fontCN; color: win.quasarWhite; wrapMode: Text.WordWrap; horizontalAlignment: Text.AlignHCenter }
                        }
                    }
                    NovaCarouselSlide {
                        name: "3"
                        Column {
                            anchors.centerIn: parent
                            width: parent.width - 120
                            spacing: 16
                            NovaIcon { anchors.horizontalCenter: parent.horizontalCenter; icon: "img:" + Qt.resolvedUrl("assets/white/terrain.svg"); size: 56; monochrome: false }
                            Text { width: parent.width; text: win.shortLorem; font.pixelSize: 14; font.family: win.fontCN; color: win.quasarWhite; wrapMode: Text.WordWrap; horizontalAlignment: Text.AlignHCenter }
                        }
                    }
                }

                // 官方 control-type="flat" + control-color="white"：白色 chevron 图标，无圆底
                Item {
                    x: 16
                    y: (parent.height - height) / 2
                    width: 36; height: 36
                    visible: win.primaryIndex > 0
                    NovaIcon { anchors.centerIn: parent; icon: "img:" + Qt.resolvedUrl("assets/white/chevron_left.svg"); size: 28; monochrome: false }
                    MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: primary.previous() }
                }
                Item {
                    x: parent.width - width - 16
                    y: (parent.height - height) / 2
                    width: 36; height: 36
                    visible: win.primaryIndex < 3
                    NovaIcon { anchors.centerIn: parent; icon: "img:" + Qt.resolvedUrl("assets/white/chevron_right.svg"); size: 28; monochrome: false }
                    MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: primary.next() }
                }

                // #navigation-icon 槽：active = q-btn(icon home, color yellow, flat round, size lg)
                // 其余 = q-btn(icon lens, color white, flat round, size sm) + inactive opacity .7
                Row {
                    anchors.bottom: parent.bottom
                    anchors.bottomMargin: 16
                    anchors.horizontalCenter: parent.horizontalCenter
                    spacing: 8                     // .q-btn margin: 6px 4px
                    Repeater {
                        model: 4
                        Item {
                            required property int index
                            width: 24
                            height: 24
                            NovaIcon {
                                anchors.centerIn: parent
                                icon: "img:" + Qt.resolvedUrl("assets/yellow/home.svg")
                                size: 24
                                monochrome: false
                                visible: win.primaryIndex === index
                            }
                            Rectangle {
                                anchors.centerIn: parent
                                width: 10
                                height: 10
                                radius: 5
                                color: win.quasarWhite
                                opacity: 0.7
                                visible: win.primaryIndex !== index
                            }
                            MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: primary.goTo(index, true) }
                        }
                    }
                }
            }

            // ── Usage · Media content（官方 4 图 + arrows / navigation / infinite）──
            Text { text: "Media content · ImageSlides"; font.pixelSize: 18; font.bold: true; font.family: win.fontCN; color: win.quasarInk }
            Rectangle {
                width: parent.width
                height: win.carouselHeight       // 官方 .q-carousel 默认 400px
                radius: win.corner
                clip: true
                NovaCarousel {
                    id: media
                    anchors.fill: parent
                    modelValue: win.mediaIndex
                    animated: true
                    transitionDuration: 300
                    navigation: true             // 组件库导航点（白色 lens 等价）
                    infinite: true
                    controlTint: win.quasarWhite         // .q-carousel__control color:#fff
                    controlTextColor: win.quasarWhite
                    onUpdateModelValue: function (name) { win.mediaIndex = Number(name) }
                    NovaCarouselSlide { name: "0"; imgSrc: Qt.resolvedUrl("assets/mountains.jpg") }
                    NovaCarouselSlide { name: "1"; imgSrc: Qt.resolvedUrl("assets/parallax1.jpg") }
                    NovaCarouselSlide { name: "2"; imgSrc: Qt.resolvedUrl("assets/parallax2.jpg") }
                    NovaCarouselSlide { name: "3"; imgSrc: Qt.resolvedUrl("assets/quasar.jpg") }
                }
                // 官方 flat 白色 chevron 箭头（left/right 16px，28px 图标）
                Item {
                    x: 16
                    y: (parent.height - height) / 2
                    width: 36; height: 36
                    NovaIcon { anchors.centerIn: parent; icon: "img:" + Qt.resolvedUrl("assets/white/chevron_left.svg"); size: 28; monochrome: false }
                    MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: media.previous() }
                }
                Item {
                    x: parent.width - width - 16
                    y: (parent.height - height) / 2
                    width: 36; height: 36
                    NovaIcon { anchors.centerIn: parent; icon: "img:" + Qt.resolvedUrl("assets/white/chevron_right.svg"); size: 28; monochrome: false }
                    MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: media.next() }
                }
            }

            Text {
                width: parent.width
                text: "完现口径：$primary #1976D2 / $yellow #ffeb3b / .q-carousel 400px（Custom navigation 300px）/ .rounded-borders 4 / icon 56px / 箭头 28px / 正文 14px / glossy 4 段渐变 / 官方 4 图本地化。等价替代：CSS scale/fade 转场→NovaCarousel 滑动过渡；控件层按官方 flat 白色 chevron + lens 圆点复刻（NovaCarousel 内置为 filled 圆钮）；键盘 tablist 未复刻。"
                font.pixelSize: 12
                font.family: win.fontCN
                color: win.quasarMuted
                wrapMode: Text.WordWrap
            }
        }
    }
}
