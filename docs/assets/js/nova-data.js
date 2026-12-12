/* 生成物：scripts/gen_apidocs.py 产出，禁止手工编辑。
   事实源：__about__.py + api/nova-api-<v>.json（自动探测） + QML + 60 张三态图 */
window.NOVA_SITE = {
  "version": "1.20.0",
  "fingerprint": "e3806f07d68ef65d",
  "typesTotal": 161,
  "repo": "https://github.com/eagleye-china/pyside-nova",
  "pypi": "https://pypi.org/project/pyside-nova/",
  "versions": [
    {
      "label": "1.20.0 · 当前站点（GA）",
      "url": ""
    },
    {
      "label": "1.20.0 · PyPI 发布页",
      "url": "https://pypi.org/project/pyside-nova/1.20.0/"
    },
    {
      "label": "main · 开发分支",
      "url": "https://github.com/eagleye-china/pyside-nova"
    }
  ],
  "components": [
    {
      "name": "NovaDualSide",
      "category": "主导航",
      "title": "双侧边工作台",
      "description": "NovaDualSide 双侧边工作台壳：左导航 + 中央画布 + 右属性，两侧独立折叠（对标 Qt Designer / VSCode 三栏布局） 组合态（宪法 1.0.0 CARF-R）：_ 私有组合上下文统一密度/层级/动效；两侧宽度归零 + 恒定锚链（CC-5）； primary/secondary 撞色标识收敛主色系角标（CC-3）；每边界唯一分隔源；槽位宿主独立铺满（CC-6）。 用法：向 leftSlot/contentSlot/rightSlot/footerSlot/overlaySlot 注入业务内容；注入顶层须 anchors.fill: parent",
      "prefix": "dual_side",
      "props": [
        {
          "name": "bordered",
          "type": "bool",
          "default": "true",
          "readonly": false,
          "kind": "bool"
        },
        {
          "name": "footerHeight",
          "type": "int",
          "default": "48",
          "readonly": false,
          "kind": "number"
        },
        {
          "name": "leftCollapsed",
          "type": "bool",
          "default": "false",
          "readonly": false,
          "kind": "bool"
        },
        {
          "name": "leftSize",
          "type": "real",
          "default": "240",
          "readonly": false,
          "kind": "number"
        },
        {
          "name": "rightCollapsed",
          "type": "bool",
          "default": "false",
          "readonly": false,
          "kind": "bool"
        },
        {
          "name": "rightSize",
          "type": "real",
          "default": "280",
          "readonly": false,
          "kind": "number"
        },
        {
          "name": "showFooter",
          "type": "bool",
          "default": "true",
          "readonly": false,
          "kind": "bool"
        }
      ],
      "slots": [
        "contentSlot",
        "footerSlot",
        "leftSlot",
        "overlaySlot",
        "rightSlot"
      ],
      "signals": [
        "leftToggled",
        "rightToggled"
      ],
      "file": "Nova/Composite/NovaDualSide.qml"
    },
    {
      "name": "NovaSidebar",
      "category": "主导航",
      "title": "侧边导航工作台",
      "description": "NovaSidebar 侧边导航工作台壳：单色系品牌渐变轨 + 浮起侧栏卡 + 五槽骨架（对标 Quasar QLayout + QDrawer） 组合态（宪法 1.0.0 CARF-R）：_ 私有组合上下文统一密度/层级/动效；栏高归零 + 恒定锚链（CC-5，消除 visible 三元跳变）； 每边界唯一分隔源；primary→secondary 撞色渐变收敛为主色系、装饰改抽象几何（CC-3）；槽位宿主独立铺满（CC-6）。 用法：向 headerSlot/sidebarSlot/contentSlot/footerSlot/overlaySlot 注入业务内容；注入顶层须 anchors.fill: parent",
      "prefix": "sidebar",
      "props": [
        {
          "name": "bordered",
          "type": "bool",
          "default": "true",
          "readonly": false,
          "kind": "bool"
        },
        {
          "name": "breakpoint",
          "type": "int",
          "default": "1024",
          "readonly": false,
          "kind": "number"
        },
        {
          "name": "footerHeight",
          "type": "int",
          "default": "48",
          "readonly": false,
          "kind": "number"
        },
        {
          "name": "headerHeight",
          "type": "int",
          "default": "56",
          "readonly": false,
          "kind": "number"
        },
        {
          "name": "belowBreakpoint",
          "type": "bool",
          "default": "width > 0 && width < root._bp",
          "readonly": true,
          "kind": "bool"
        },
        {
          "name": "showFooter",
          "type": "bool",
          "default": "true",
          "readonly": false,
          "kind": "bool"
        },
        {
          "name": "showHeader",
          "type": "bool",
          "default": "true",
          "readonly": false,
          "kind": "bool"
        },
        {
          "name": "sidebarCollapsed",
          "type": "bool",
          "default": "false",
          "readonly": false,
          "kind": "bool"
        },
        {
          "name": "sidebarSize",
          "type": "real",
          "default": "260",
          "readonly": false,
          "kind": "number"
        }
      ],
      "slots": [
        "contentSlot",
        "footerSlot",
        "headerSlot",
        "overlaySlot",
        "sidebarSlot"
      ],
      "signals": [
        "sidebarToggled"
      ],
      "file": "Nova/Composite/NovaSidebar.qml"
    },
    {
      "name": "NovaTabShell",
      "category": "主导航",
      "title": "标签页工作台",
      "description": "NovaTabShell 标签页工作台壳：下划线激活指示条 + 标签栏 + 内容容器 + 状态栏（对标 Quasar QTabs） 组合态（宪法 1.0.0 CARF-R）：_ 私有组合上下文统一密度/层级/动效；栏高归零 + 恒定锚链（CC-5）； 三色段落收敛主色系递减条、删底边重复分隔线（CC-2/CC-3）；槽位宿主独立铺满（CC-6）。 用法：向 tabBarSlot/contentSlot/footerSlot/overlaySlot 注入业务内容；注入顶层须 anchors.fill: parent",
      "prefix": "tab_shell",
      "props": [
        {
          "name": "footerHeight",
          "type": "int",
          "default": "48",
          "readonly": false,
          "kind": "number"
        },
        {
          "name": "showFooter",
          "type": "bool",
          "default": "true",
          "readonly": false,
          "kind": "bool"
        },
        {
          "name": "showTabBar",
          "type": "bool",
          "default": "true",
          "readonly": false,
          "kind": "bool"
        },
        {
          "name": "tabBarHeight",
          "type": "int",
          "default": "44",
          "readonly": false,
          "kind": "number"
        }
      ],
      "slots": [
        "contentSlot",
        "footerSlot",
        "overlaySlot",
        "tabBarSlot"
      ],
      "signals": [
        "tabActivated",
        "tabAddRequested",
        "tabCloseRequested"
      ],
      "file": "Nova/Composite/NovaTabShell.qml"
    },
    {
      "name": "NovaTopNavigation",
      "category": "主导航",
      "title": "顶部导航工作台",
      "description": "NovaTopNavigation 顶部导航工作台壳：胶囊导航台 + 悬浮下拉 + 主内容 + 状态栏（对标 Quasar QLayout header 导航） 组合态（宪法 1.0.0 CARF-R）：_ 私有组合上下文统一密度/层级/动效；栏高归零 + 恒定锚链（CC-5）； 单一分隔源、装饰收敛主色系抽象几何（CC-3）；槽位宿主独立铺满（CC-6）。 用法：向 headerSlot/menuSlot/contentSlot/footerSlot/overlaySlot 注入业务内容；注入顶层须 anchors.fill: parent",
      "prefix": "top_navigation",
      "props": [
        {
          "name": "footerHeight",
          "type": "int",
          "default": "48",
          "readonly": false,
          "kind": "number"
        },
        {
          "name": "headerHeight",
          "type": "int",
          "default": "56",
          "readonly": false,
          "kind": "number"
        },
        {
          "name": "menuHeight",
          "type": "int",
          "default": "160",
          "readonly": false,
          "kind": "number"
        },
        {
          "name": "menuOpen",
          "type": "bool",
          "default": "false",
          "readonly": false,
          "kind": "bool"
        },
        {
          "name": "showFooter",
          "type": "bool",
          "default": "true",
          "readonly": false,
          "kind": "bool"
        },
        {
          "name": "showHeader",
          "type": "bool",
          "default": "true",
          "readonly": false,
          "kind": "bool"
        }
      ],
      "slots": [
        "contentSlot",
        "footerSlot",
        "headerSlot",
        "menuSlot",
        "overlaySlot"
      ],
      "signals": [
        "menuToggled"
      ],
      "file": "Nova/Composite/NovaTopNavigation.qml"
    },
    {
      "name": "NovaCardGrid",
      "category": "多栏工作台",
      "title": "卡片网格壳",
      "description": "NovaCardGrid 卡片网格壳：筛选工具条 + 网格骨架 + 分页状态栏（对标组件画廊 / 模板市场） 组合态（宪法 1.0.0 CARF-R）：_ 私有组合上下文统一密度/层级/动效；栏高归零 + 恒定锚链（CC-5）； 伪筛选胶囊 / 伪视图切换钮改为主色系抽象几何（CC-3）；槽位宿主独立铺满（CC-6）。 用法：向 filterSlot/gridSlot/footerSlot/overlaySlot 注入业务内容；注入顶层须 anchors.fill: parent",
      "prefix": "card_grid",
      "props": [
        {
          "name": "filterHeight",
          "type": "int",
          "default": "52",
          "readonly": false,
          "kind": "number"
        },
        {
          "name": "footerHeight",
          "type": "int",
          "default": "48",
          "readonly": false,
          "kind": "number"
        },
        {
          "name": "padding",
          "type": "int",
          "default": "12",
          "readonly": false,
          "kind": "number"
        },
        {
          "name": "showFilter",
          "type": "bool",
          "default": "true",
          "readonly": false,
          "kind": "bool"
        },
        {
          "name": "showFooter",
          "type": "bool",
          "default": "true",
          "readonly": false,
          "kind": "bool"
        }
      ],
      "slots": [
        "filterSlot",
        "footerSlot",
        "gridSlot",
        "overlaySlot"
      ],
      "signals": [],
      "file": "Nova/Composite/NovaCardGrid.qml"
    },
    {
      "name": "NovaCompare",
      "category": "多栏工作台",
      "title": "双栏对比壳",
      "description": "NovaCompare 双栏对比壳：中缝分隔 + 等宽双面板 + 控制栏 + 状态栏（对标代码 / 配置 diff 工具） 组合态（宪法 1.0.0 CARF-R）：_ 私有组合上下文统一密度/层级/动效；栏高归零 + 恒定锚链（CC-5）； A/B 贯穿色条与伪调节柄箭头改为主色系角标 + 抽象短条（CC-2/CC-3）；槽位宿主独立铺满（CC-6）。 用法：向 controlSlot/leftSlot/rightSlot/footerSlot/overlaySlot 注入业务内容；注入顶层须 anchors.fill: parent",
      "prefix": "compare",
      "props": [
        {
          "name": "controlHeight",
          "type": "int",
          "default": "48",
          "readonly": false,
          "kind": "number"
        },
        {
          "name": "divider",
          "type": "bool",
          "default": "true",
          "readonly": false,
          "kind": "bool"
        },
        {
          "name": "footerHeight",
          "type": "int",
          "default": "48",
          "readonly": false,
          "kind": "number"
        },
        {
          "name": "showControl",
          "type": "bool",
          "default": "true",
          "readonly": false,
          "kind": "bool"
        },
        {
          "name": "showFooter",
          "type": "bool",
          "default": "true",
          "readonly": false,
          "kind": "bool"
        },
        {
          "name": "syncScroll",
          "type": "bool",
          "default": "false",
          "readonly": false,
          "kind": "bool"
        }
      ],
      "slots": [
        "controlSlot",
        "footerSlot",
        "leftSlot",
        "overlaySlot",
        "rightSlot"
      ],
      "signals": [
        "syncScrollToggled"
      ],
      "file": "Nova/Composite/NovaCompare.qml"
    },
    {
      "name": "NovaThreeColumn",
      "category": "多栏工作台",
      "title": "三栏工作台",
      "description": "NovaThreeColumn 三栏工作台壳：目录树 / 中列表 / 详情，三级深度色阶（对标资源管理器布局） 组合态（宪法 1.0.0 CARF-R）：_ 私有组合上下文统一密度/层级/动效；栏高归零 + 恒定锚链（CC-5）； 深色顶条与 primary→secondary 渐变收敛主色系、伪 grip 改抽象短条（CC-3）；槽位宿主独立铺满（CC-6）。 用法：向 treeSlot/listSlot/detailSlot/headerSlot/footerSlot/overlaySlot 注入业务内容；注入顶层须 anchors.fill: parent",
      "prefix": "three_column",
      "props": [
        {
          "name": "bordered",
          "type": "bool",
          "default": "true",
          "readonly": false,
          "kind": "bool"
        },
        {
          "name": "detailSize",
          "type": "real",
          "default": "320",
          "readonly": false,
          "kind": "number"
        },
        {
          "name": "footerHeight",
          "type": "int",
          "default": "48",
          "readonly": false,
          "kind": "number"
        },
        {
          "name": "headerHeight",
          "type": "int",
          "default": "56",
          "readonly": false,
          "kind": "number"
        },
        {
          "name": "showFooter",
          "type": "bool",
          "default": "false",
          "readonly": false,
          "kind": "bool"
        },
        {
          "name": "showHeader",
          "type": "bool",
          "default": "true",
          "readonly": false,
          "kind": "bool"
        },
        {
          "name": "treeSize",
          "type": "real",
          "default": "220",
          "readonly": false,
          "kind": "number"
        }
      ],
      "slots": [
        "detailSlot",
        "footerSlot",
        "headerSlot",
        "listSlot",
        "overlaySlot",
        "treeSlot"
      ],
      "signals": [
        "columnResized"
      ],
      "file": "Nova/Composite/NovaThreeColumn.qml"
    },
    {
      "name": "NovaDrawerPanel",
      "category": "浮层容器",
      "title": "侧边滑出面板壳",
      "description": "NovaDrawerPanel 侧边滑出面板壳：单色系侧缘轨 + 抽象短条 + 非模态临时面板（区别于常驻 Sidebar） 组合态（宪法 1.0.0 CARF-R）：_ 私有组合上下文统一密度/层级/动效；栏高归零 + 恒定锚链（CC-5）； primary→secondary 撞色轨收敛主色系、伪 grabber 把手改抽象几何（CC-3）；槽位宿主独立铺满（CC-6）。 用法：向 titleSlot/contentSlot/actionsSlot 注入业务内容；注入顶层须 anchors.fill: parent",
      "prefix": "drawer_panel",
      "props": [
        {
          "name": "actionsHeight",
          "type": "int",
          "default": "56",
          "readonly": false,
          "kind": "number"
        },
        {
          "name": "open",
          "type": "bool",
          "default": "false",
          "readonly": false,
          "kind": "bool"
        },
        {
          "name": "bySide",
          "type": "string",
          "default": "NovaTheme.isRtl ? (root.side === \"left\" ? \"right\" : \"left\") : root.side",
          "readonly": true,
          "kind": "string"
        },
        {
          "name": "scrim",
          "type": "bool",
          "default": "false",
          "readonly": false,
          "kind": "bool"
        },
        {
          "name": "showActions",
          "type": "bool",
          "default": "false",
          "readonly": false,
          "kind": "bool"
        },
        {
          "name": "showTitle",
          "type": "bool",
          "default": "true",
          "readonly": false,
          "kind": "bool"
        },
        {
          "name": "side",
          "type": "string",
          "default": "\"right\"",
          "readonly": false,
          "kind": "string"
        },
        {
          "name": "size",
          "type": "real",
          "default": "360",
          "readonly": false,
          "kind": "number"
        },
        {
          "name": "titleHeight",
          "type": "int",
          "default": "52",
          "readonly": false,
          "kind": "number"
        }
      ],
      "slots": [
        "actionsSlot",
        "contentSlot",
        "titleSlot"
      ],
      "signals": [
        "closeRequested"
      ],
      "file": "Nova/Composite/NovaDrawerPanel.qml"
    },
    {
      "name": "NovaModal",
      "category": "浮层容器",
      "title": "模态弹窗壳",
      "description": "NovaModal 模态弹窗壳：单色系顶条 + 抽象短条 + 浮起卡片 + 遮罩，ESC / 点遮罩关闭（对标 Quasar QDialog） 组合态（宪法 1.0.0 CARF-R）：_ 私有组合上下文统一密度/层级/动效；栏高归零 + 恒定锚链（CC-5）； 三色渐变顶条收敛主色系、伪拖拽把手改抽象几何（CC-3）；槽位宿主独立铺满（CC-6）；遮罩为功能性例外。 用法：向 titleSlot/contentSlot/actionsSlot 注入业务内容；注入顶层须 anchors.fill: parent",
      "prefix": "modal",
      "props": [
        {
          "name": "actionsHeight",
          "type": "int",
          "default": "56",
          "readonly": false,
          "kind": "number"
        },
        {
          "name": "dismissOnMask",
          "type": "bool",
          "default": "true",
          "readonly": false,
          "kind": "bool"
        },
        {
          "name": "maxHeight",
          "type": "real",
          "default": "620",
          "readonly": false,
          "kind": "number"
        },
        {
          "name": "maxWidth",
          "type": "real",
          "default": "520",
          "readonly": false,
          "kind": "number"
        },
        {
          "name": "open",
          "type": "bool",
          "default": "false",
          "readonly": false,
          "kind": "bool"
        },
        {
          "name": "showActions",
          "type": "bool",
          "default": "true",
          "readonly": false,
          "kind": "bool"
        },
        {
          "name": "showTitle",
          "type": "bool",
          "default": "true",
          "readonly": false,
          "kind": "bool"
        },
        {
          "name": "titleHeight",
          "type": "int",
          "default": "52",
          "readonly": false,
          "kind": "number"
        }
      ],
      "slots": [
        "actionsSlot",
        "contentSlot",
        "titleSlot"
      ],
      "signals": [
        "closeRequested"
      ],
      "file": "Nova/Composite/NovaModal.qml"
    },
    {
      "name": "NovaBlankPage",
      "category": "独立页壳",
      "title": "纯净单页壳",
      "description": "NovaBlankPage 纯净单页壳：居中阅读栏 + Header + Content + Footer，最克制的可定制基底（无侧栏 / 无标签导航） 组合态（宪法 1.0.0 CARF-R）：_ 私有组合上下文统一密度/层级/动效；栏高归零 + 恒定锚链（CC-5）； 阅读栏 padding 与 NovaPage padding 合并为单一边距（CC-1）；槽位宿主独立铺满（CC-6）。 用法：向 headerSlot/contentSlot/footerSlot/overlaySlot 注入业务内容；注入顶层须 anchors.fill: parent",
      "prefix": "blank_page",
      "props": [
        {
          "name": "footerHeight",
          "type": "int",
          "default": "48",
          "readonly": false,
          "kind": "number"
        },
        {
          "name": "headerHeight",
          "type": "int",
          "default": "56",
          "readonly": false,
          "kind": "number"
        },
        {
          "name": "padding",
          "type": "int",
          "default": "24",
          "readonly": false,
          "kind": "number"
        },
        {
          "name": "showFooter",
          "type": "bool",
          "default": "true",
          "readonly": false,
          "kind": "bool"
        },
        {
          "name": "showHeader",
          "type": "bool",
          "default": "true",
          "readonly": false,
          "kind": "bool"
        }
      ],
      "slots": [
        "contentSlot",
        "footerSlot",
        "headerSlot",
        "overlaySlot"
      ],
      "signals": [],
      "file": "Nova/Composite/NovaBlankPage.qml"
    },
    {
      "name": "NovaMediaPlayer",
      "category": "未分类",
      "title": "",
      "description": "T60（2026-12-09）物理上移至 Composite/ 父目录：与 10 个布局原语同层， LayoutShell/ 现只余 10 原语 + 2 应用扩展（13 个转发展开件已于 1.19.0 退场）。 NovaMediaPlayer —— 统一音视频播放控制层（对标 Quasar QMediaPlayer 官方应用扩展） 上游：Refined HTML5 audio and video controls；Nova 以统一控制条组合，复用现盘 NovaVideo/NovaAudio 语义",
      "prefix": null,
      "props": [
        {
          "name": "alarmPriority",
          "type": "int",
          "default": "0",
          "readonly": false,
          "kind": "number"
        },
        {
          "name": "disable",
          "type": "bool",
          "default": "false",
          "readonly": false,
          "kind": "bool"
        },
        {
          "name": "duration",
          "type": "real",
          "default": "0",
          "readonly": false,
          "kind": "number"
        },
        {
          "name": "mute",
          "type": "bool",
          "default": "false",
          "readonly": false,
          "kind": "bool"
        },
        {
          "name": "offlineFallback",
          "type": "bool",
          "default": "false",
          "readonly": false,
          "kind": "bool"
        },
        {
          "name": "playing",
          "type": "bool",
          "default": "false",
          "readonly": false,
          "kind": "bool"
        },
        {
          "name": "position",
          "type": "real",
          "default": "0",
          "readonly": false,
          "kind": "number"
        },
        {
          "name": "hasSource",
          "type": "bool",
          "default": "root.src.toString() !== \"\"",
          "readonly": true,
          "kind": "bool"
        },
        {
          "name": "t49CapsNovaMediaPlayer",
          "type": "var",
          "default": "({",
          "readonly": true,
          "kind": "other"
        },
        {
          "name": "timeLabel",
          "type": "string",
          "default": "root._fmt(root._clampedPosition * root.duration) + \" / \" + root._fmt(root.duration)",
          "readonly": true,
          "kind": "string"
        },
        {
          "name": "showFullscreen",
          "type": "bool",
          "default": "true",
          "readonly": false,
          "kind": "bool"
        },
        {
          "name": "src",
          "type": "url",
          "default": "\"\"",
          "readonly": false,
          "kind": "other"
        },
        {
          "name": "title",
          "type": "string",
          "default": "\"\"",
          "readonly": false,
          "kind": "string"
        },
        {
          "name": "volume",
          "type": "real",
          "default": "1.0",
          "readonly": false,
          "kind": "number"
        }
      ],
      "slots": [],
      "signals": [
        "alarmRaised",
        "fullscreenRequested",
        "muteIntent",
        "pauseRequested",
        "playRequested",
        "seekIntent",
        "stopRequested",
        "volumeIntent"
      ],
      "file": "Nova/Composite/NovaMediaPlayer.qml"
    },
    {
      "name": "NovaWindow",
      "category": "未分类",
      "title": "",
      "description": "T60（2026-12-09）物理上移至 Composite/ 父目录：与 10 个布局原语同层， LayoutShell/ 现只余 10 原语 + 2 应用扩展（13 个转发展开件已于 1.19.0 退场）。 NovaWindow —— 浮动/可移动/可缩放的内嵌伪窗口面板（对标 Quasar QWindow 官方应用扩展） 上游：Floating, movable and resizable window panels。",
      "prefix": null,
      "props": [
        {
          "name": "closable",
          "type": "bool",
          "default": "true",
          "readonly": false,
          "kind": "bool"
        },
        {
          "name": "disable",
          "type": "bool",
          "default": "false",
          "readonly": false,
          "kind": "bool"
        },
        {
          "name": "geometry",
          "type": "rect",
          "default": "Qt.rect(0, 0, 480, 320)",
          "readonly": false,
          "kind": "other"
        },
        {
          "name": "minHeight",
          "type": "real",
          "default": "120",
          "readonly": false,
          "kind": "number"
        },
        {
          "name": "minWidth",
          "type": "real",
          "default": "160",
          "readonly": false,
          "kind": "number"
        },
        {
          "name": "movable",
          "type": "bool",
          "default": "true",
          "readonly": false,
          "kind": "bool"
        },
        {
          "name": "resizable",
          "type": "bool",
          "default": "true",
          "readonly": false,
          "kind": "bool"
        },
        {
          "name": "t49CapsNovaWindow",
          "type": "var",
          "default": "({",
          "readonly": true,
          "kind": "other"
        },
        {
          "name": "title",
          "type": "string",
          "default": "\"\"",
          "readonly": false,
          "kind": "string"
        }
      ],
      "slots": [],
      "signals": [
        "activated",
        "closeRequested",
        "geometryChangeIntent"
      ],
      "file": "Nova/Composite/NovaWindow.qml"
    }
  ],
  "gallery": [
    "page-00.png",
    "page-01.png",
    "page-02.png",
    "page-03.png",
    "page-04.png",
    "page-05.png",
    "page-06.png",
    "page-07.png",
    "page-08.png",
    "page-09.png",
    "page-10.png",
    "page-11.png",
    "page-12.png",
    "page-13.png",
    "page-14.png",
    "page-15.png",
    "page-16.png",
    "page-17.png",
    "page-18.png",
    "page-19.png",
    "page-20.png",
    "page-21.png",
    "page-22.png",
    "page-23.png"
  ]
};
