// examples/uploader_demo/main.qml
// A 路铺开：状态机/切档/双 switch 上收 _kit/DemoHarness.qml（语义与门禁契约不变）。
// NovaUploader · Quasar Usage 14 节「逐节真交互」标杆页（服务/复合类手写，非生成物）。
// 规格：每节 = 真实组件实例 + 可操作控件 + 状态行可见反馈 + signal 接线；
//   页级 snapshot(idx)/exercise(idx) 供门禁真机逐节取证，演练按钮与 exercise 同路径。
// qmllint disable unqualified missing-property
import QtQuick
import Nova.Services
import Nova.Controls
import "../_kit"

Item {
    id: demoRoot
    property var pal: null
    readonly property string componentName: "NovaUploader"
    readonly property var sections: ["Design", "Uploading multiple files", "Restricting upload", "Adding headers", "Handling upload", "Factory function", "Slots", "Node.js", "ASP.NET MVC/Core", "Spring", "PHP/Laravel", "Python/Flask", "Julia/Genie", "Perl/Mojolicious"]
    property var cards: []
    Component.onCompleted: {
        demoRoot.cards = [c1, c2, c3, c4, c5, c6, c7, c8, c9, c10, c11, c12, c13, c14]
        st.probes = [
            { get: function() { return "1:" + "flat=" + (up1.flat) + "/" + "bd=" + (up1.bordered) } },
            { get: function() { return "2:" + "multi=" + (up2.multiple) } },
            { get: function() { return "3:" + "accept=" + (up3.accept) + "/" + "mf=" + (up3.maxFiles) } },
            { get: function() { return "4:" + "hdr=" + (st.at(4)) } },
            { get: function() { return "5:" + "auto=" + (up5.autoUpload) } },
            { get: function() { return "6:" + "method=" + (up6.method) } },
            { get: function() { return "7:" + "label=" + (up7.label) + "/" + "sq=" + (up7.square) } },
            { get: function() { return "8:" + "url=" + (up8.url) } },
            { get: function() { return "9:" + "url=" + (up9.url) } },
            { get: function() { return "10:" + "url=" + (up10.url) } },
            { get: function() { return "11:" + "url=" + (up11.url) } },
            { get: function() { return "12:" + "url=" + (up12.url) } },
            { get: function() { return "13:" + "url=" + (up13.url) } },
            { get: function() { return "14:" + "url=" + (up14.url) } }
        ]
    }

    // ── 逐节取证脚手架（共享 kit · 数据驱动）──
    DemoHarness {
        id: st
        count: 14
        steps: [2, 2, 3, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2]
    }

    function snapshot(idx) { return st.snap(idx) }
    function exercise(idx) { st.step(idx) }

    // ── 演练条 ──
    Rectangle {
        anchors.top: parent.top; anchors.left: parent.left; anchors.right: parent.right
        height: 44; z: 5
        color: (demoRoot.pal ? demoRoot.pal.surfaceAlt : NovaTheme.surfaceAlt)
        border.width: 1; border.color: (demoRoot.pal ? demoRoot.pal.outline : NovaTheme.outline)
        Flickable {
            anchors.fill: parent; contentWidth: row.width; clip: true; flickableDirection: Flickable.HorizontalFlick
            Row { id: row; spacing: 6; anchors.verticalCenter: parent.verticalCenter; leftPadding: 8
                Repeater {
                    model: 14
                    NovaBtn { text: "演练 " + (index + 1); size: "sm"; onClicked: demoRoot.exercise(index + 1) }
                }
            }
        }
    }

    Flickable {
        id: flick; objectName: "demoFlick"
        anchors.fill: parent; anchors.topMargin: 50
        contentWidth: col.width; contentHeight: col.height + 32; clip: true
        flickableDirection: Flickable.VerticalFlick
        Column { id: col; x: 16; y: 8; width: flick.width - 32; spacing: 14

            DemoCard {
                id: c1; pal: demoRoot.pal
                title: "01 · Design"
                note: "Quasar QUploader · Design → 本库 NovaUploader 真交互；属性位/意图信号真实切换读回。"
                status: "c1=" + "flat=" + (up1.flat) + "/" + "bd=" + (up1.bordered)
                Column { width: parent.width; spacing: 8
                    NovaUploader {
                        id: up1
                        width: parent.width; height: 40
                        flat: st.at(1)===1
                        bordered: st.at(1)===0
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(1) }
                        NovaChip { text: "c1=" + st.at(1); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c2; pal: demoRoot.pal
                title: "02 · Uploading multiple files"
                note: "Quasar QUploader · Uploading multiple files → 本库 NovaUploader 真交互；属性位/意图信号真实切换读回。"
                status: "c2=" + "multi=" + (up2.multiple)
                Column { width: parent.width; spacing: 8
                    NovaUploader {
                        id: up2
                        width: parent.width; height: 40
                        multiple: st.at(2)===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(2) }
                        NovaChip { text: "c2=" + st.at(2); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c3; pal: demoRoot.pal
                title: "03 · Restricting upload"
                note: "Quasar QUploader · Restricting upload → 本库 NovaUploader 真交互；属性位/意图信号真实切换读回。"
                status: "c3=" + "accept=" + (up3.accept) + "/" + "mf=" + (up3.maxFiles)
                Column { width: parent.width; spacing: 8
                    NovaUploader {
                        id: up3
                        width: parent.width; height: 40
                        accept: ['', '.jpg', '.pdf'][st.at(3)]
                        maxFiles: st.at(3)===2 ? 3 : 0
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(3) }
                        NovaChip { text: "c3=" + st.at(3); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c4; pal: demoRoot.pal
                title: "04 · Adding headers"
                note: "Quasar QUploader · Adding headers → 本库 NovaUploader 真交互；属性位/意图信号真实切换读回。"
                status: "c4=" + "hdr=" + (st.at(4))
                Column { width: parent.width; spacing: 8
                    NovaUploader {
                        id: up4
                        width: parent.width; height: 40
                        headers: st.at(4)===1 ? ({'X-T':'v'}) : ({})
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(4) }
                        NovaChip { text: "c4=" + st.at(4); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c5; pal: demoRoot.pal
                title: "05 · Handling upload"
                note: "Quasar QUploader · Handling upload → 本库 NovaUploader 真交互；属性位/意图信号真实切换读回。"
                status: "c5=" + "auto=" + (up5.autoUpload)
                Column { width: parent.width; spacing: 8
                    NovaUploader {
                        id: up5
                        width: parent.width; height: 40
                        autoUpload: st.at(5)===1
                        onUploadRequested: function(){ st.setLevel(5, 1)}
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(5) }
                        NovaChip { text: "c5=" + st.at(5); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c6; pal: demoRoot.pal
                title: "06 · Factory function"
                note: "Quasar QUploader · Factory function → 本库 NovaUploader 真交互；属性位/意图信号真实切换读回。"
                status: "c6=" + "method=" + (up6.method)
                Column { width: parent.width; spacing: 8
                    NovaUploader {
                        id: up6
                        width: parent.width; height: 40
                        method: st.at(6)===1 ? 'PUT' : 'POST'
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(6) }
                        NovaChip { text: "c6=" + st.at(6); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c7; pal: demoRoot.pal
                title: "07 · Slots"
                note: "Quasar QUploader · Slots → 本库 NovaUploader 真交互；属性位/意图信号真实切换读回。"
                status: "c7=" + "label=" + (up7.label) + "/" + "sq=" + (up7.square)
                Column { width: parent.width; spacing: 8
                    NovaUploader {
                        id: up7
                        width: parent.width; height: 40
                        label: st.at(7)===1 ? 'Choose' : '选择文件上传'
                        square: st.at(7)===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(7) }
                        NovaChip { text: "c7=" + st.at(7); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c8; pal: demoRoot.pal
                title: "08 · Node.js"
                note: "Quasar QUploader · Node.js → 本库 NovaUploader 真交互；属性位/意图信号真实切换读回。 后端服务端示例（Node/ASP.NET/Spring/PHP/Python/Julia/Perl）Qt 无对等，本库以 url/方法属性位等效，如实标注不虚报 1:1。"
                status: "c8=" + "url=" + (up8.url)
                Column { width: parent.width; spacing: 8
                    NovaUploader {
                        id: up8
                        width: parent.width; height: 40
                        url: st.at(8)===1 ? '/node' : ''
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(8) }
                        NovaChip { text: "c8=" + st.at(8); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c9; pal: demoRoot.pal
                title: "09 · ASP.NET MVC/Core"
                note: "Quasar QUploader · ASP.NET MVC/Core → 本库 NovaUploader 真交互；属性位/意图信号真实切换读回。 后端服务端示例（Node/ASP.NET/Spring/PHP/Python/Julia/Perl）Qt 无对等，本库以 url/方法属性位等效，如实标注不虚报 1:1。"
                status: "c9=" + "url=" + (up9.url)
                Column { width: parent.width; spacing: 8
                    NovaUploader {
                        id: up9
                        width: parent.width; height: 40
                        url: st.at(9)===1 ? '/aspnet' : ''
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(9) }
                        NovaChip { text: "c9=" + st.at(9); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c10; pal: demoRoot.pal
                title: "10 · Spring"
                note: "Quasar QUploader · Spring → 本库 NovaUploader 真交互；属性位/意图信号真实切换读回。 后端服务端示例（Node/ASP.NET/Spring/PHP/Python/Julia/Perl）Qt 无对等，本库以 url/方法属性位等效，如实标注不虚报 1:1。"
                status: "c10=" + "url=" + (up10.url)
                Column { width: parent.width; spacing: 8
                    NovaUploader {
                        id: up10
                        width: parent.width; height: 40
                        url: st.at(10)===1 ? '/spring' : ''
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(10) }
                        NovaChip { text: "c10=" + st.at(10); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c11; pal: demoRoot.pal
                title: "11 · PHP/Laravel"
                note: "Quasar QUploader · PHP/Laravel → 本库 NovaUploader 真交互；属性位/意图信号真实切换读回。 后端服务端示例（Node/ASP.NET/Spring/PHP/Python/Julia/Perl）Qt 无对等，本库以 url/方法属性位等效，如实标注不虚报 1:1。"
                status: "c11=" + "url=" + (up11.url)
                Column { width: parent.width; spacing: 8
                    NovaUploader {
                        id: up11
                        width: parent.width; height: 40
                        url: st.at(11)===1 ? '/laravel' : ''
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(11) }
                        NovaChip { text: "c11=" + st.at(11); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c12; pal: demoRoot.pal
                title: "12 · Python/Flask"
                note: "Quasar QUploader · Python/Flask → 本库 NovaUploader 真交互；属性位/意图信号真实切换读回。 后端服务端示例（Node/ASP.NET/Spring/PHP/Python/Julia/Perl）Qt 无对等，本库以 url/方法属性位等效，如实标注不虚报 1:1。"
                status: "c12=" + "url=" + (up12.url)
                Column { width: parent.width; spacing: 8
                    NovaUploader {
                        id: up12
                        width: parent.width; height: 40
                        url: st.at(12)===1 ? '/flask' : ''
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(12) }
                        NovaChip { text: "c12=" + st.at(12); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c13; pal: demoRoot.pal
                title: "13 · Julia/Genie"
                note: "Quasar QUploader · Julia/Genie → 本库 NovaUploader 真交互；属性位/意图信号真实切换读回。 后端服务端示例（Node/ASP.NET/Spring/PHP/Python/Julia/Perl）Qt 无对等，本库以 url/方法属性位等效，如实标注不虚报 1:1。"
                status: "c13=" + "url=" + (up13.url)
                Column { width: parent.width; spacing: 8
                    NovaUploader {
                        id: up13
                        width: parent.width; height: 40
                        url: st.at(13)===1 ? '/genie' : ''
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(13) }
                        NovaChip { text: "c13=" + st.at(13); dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c14; pal: demoRoot.pal
                title: "14 · Perl/Mojolicious"
                note: "Quasar QUploader · Perl/Mojolicious → 本库 NovaUploader 真交互；属性位/意图信号真实切换读回。 后端服务端示例（Node/ASP.NET/Spring/PHP/Python/Julia/Perl）Qt 无对等，本库以 url/方法属性位等效，如实标注不虚报 1:1。"
                status: "c14=" + "url=" + (up14.url)
                Column { width: parent.width; spacing: 8
                    NovaUploader {
                        id: up14
                        width: parent.width; height: 40
                        url: st.at(14)===1 ? '/mojo' : ''
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.exercise(14) }
                        NovaChip { text: "c14=" + st.at(14); dense: true; outlined: true }
                    }
                }
            }

        }
    }
}
