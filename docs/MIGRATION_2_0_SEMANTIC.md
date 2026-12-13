# 2.0 语义 API 迁移指南（1.20.0 → 2.0.0）

> 状态：**工作区文档，零发布**。2.0.0 解封分两批：第一批 S1–S6 六类语义（11 个类型×成员实例），
> 第二批 B 档 5 项语义补齐（4 个公开成员）；累计冻结面 `api/nova-api-2.0.0.json`（161 类型，
> 指纹 `4e1ffe57aa1352d7`）。发布归 CSA。
> 法源：`proposals/SPEC_V2_SEMANTIC_API.md`、`proposals/v2_semantic_api_todo.json`、
> `parity/semantic_gap_rules.json::implementation`、`parity/governance_rules.json::ratchet_policy.calibration_note`（T71）。

## 1. 迁移原则

- **只增不减**：2.0.0 相对 1.20.0 零删除、零改签名，全部为 additive；既有消费侧代码不改也能跑。
- **语义上收**：1.20.0 靠演示层配方手工等效的 Quasar 语义，2.0 收进组件公开面；消费侧应逐步删掉自家等效代码。
- **不牺牲性能**：`view` 一次解析缓存到私有位、色板纯静态查表、`showIfAbove` 由宿主在宽度跨越时统一联动、`fit` 只挂一次锚点；无新增绑定层或重绘。

## 2. 逐项映射表

| 1.20.0 消费侧等效写法 | 2.0 语义 API | 落点 |
| :-- | :-- | :-- |
| 配方 `_qs*` 8 色板 / `tint` 传值 | `bg` 语义名 + `NovaTheme.semanticBg(name)` / `semanticText(name)` | `NovaLayout` / `NovaHeader` / `NovaDrawer` / `NovaTheme` |
| `rightOpen: true` 手工初值 | `showIfAbove: true` | `NovaDrawer` + `NovaLayout._collapseIfBelow()` |
| `understandingViewProp` 状态位 | `view: "hHh Lpr lff"` | `NovaLayout` |
| `containerizedQlayout` 配置位 | 仍为宿主集成配置位，**不废弃**（Quasar `container` 为组合示例，Qt Quick 侧由宿主接线） | `NovaLayout` |
| 3 处手工 `width/height` 绑定 | `fit: true` | `NovaScrollArea` 及 inline component |
| 手工 padding 计算 | `padding` / `NovaTheme.spacingOf(name)` + `spacingTokens` | `NovaDrawer` / `NovaTheme` |
| 单一 `name` 过渡预设 | `transitionShow` / `transitionHide` 成对语义（留空回落 `name`） | `NovaTransition` |

## 3. 第二批新增成员用法

```qml
// 色板：语义名 + 色阶派生（未知名回落 transparent / textColor，不静默染错色）
NovaHeader { bg: "bg-secondary"; elevated: true }
NovaDrawer { bg: "bg-primary"; showIfAbove: true; padding: NovaTheme.spacingOf("q-pa-md") }
NovaScrollArea { fit: true }

// 间距令牌：none/xs/sm/md/lg/xl = 0/4/8/16/24/32（Quasar 档位）
NovaTheme.spacingTokens.xl        // 32
NovaTheme.spacingOf("q-gutter-sm")// 8

// 成对过渡：复用 NovaMotion 16 种预设
NovaTransition { transitionShow: "slide-right"; transitionHide: "jump-left"; show: flag }

// view 三段式：3 段 × 3 字符网格，大写为覆盖位
NovaLayout { view: "hHh Lpr lff" }
```

## 4. 废弃计划（两版本周期）

| 1.20.0 遗留位 | 处置 | 目标 |
| :-- | :-- | :-- |
| `understandingViewProp` | `// DEPRECATED 1.20` 标注，保留历史状态位不删 | 2.1 或 3.0 视消费侧清零情况移除（须走 major/minor 流程） |
| `containerizedQlayout` | **不废弃**，宿主集成配置位沿用 | 长期保留 |
| 单一 `name` 过渡用法 | 兼容回落，推荐改用 `transitionShow`/`transitionHide` | 逐步迁移 |
| 消费侧 `_qs*` / 手工宽高等效 | 已在 `examples/_kit/DrawerRecipe.qml` 回收 | 已完成 |

标注只加注释、不改签名，冻结面逐字不变；移除公开成员属破坏性变更，须另立 major 议题并经 CSA 明示。

## 5. 验收判据

- `scripts/check_api_freeze.py`：161 类型零漂移、命名红线 0 违规、指纹 `4e1ffe57aa1352d7`。
- `output/_probe_b_semantic.py`：32 项契约（色板 / 色阶 / 间距 / 过渡 / view 网格）ALL PASS。
- `scripts/verify_usage_gallery.py --static` / `--page 38` / 全量 161/161 真机门禁。
- `scripts/gen_semantic_gap_inventory.py --check`、`parity/semantic_candidate_review.json`（25 单元 / 7 类型，0 确认功能缺失）。
- 治理链：`check_coverage_ratchet` 80/80、`check_d1_adjudication` 21/21、`check_behavior_binding` 15/15。

## 6. 如实边界

- `parity/archive/` 下 T69/T84/T68/t43 等史料基线**不回改**；本轮按 T71 calibration 前移现行基线。
- `gen_behavior_matrix.py --apply` 因 T42 时点史料锚（`api/nova-api-1.13.0.json` 指纹漂移）拒写，属存量史料口径，本轮不扩权回改史料；其 `--check` 与门禁均 PASS。
- `commit / push / tag / PyPI / 站点` 归 CSA；重签不等于发布。
