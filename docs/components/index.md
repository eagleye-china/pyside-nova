# 组合根容器（12 项）

> **Nova.Composite.LayoutShell** · pyside-nova **1.20.0** · **161 个导出类型** · API 冻结指纹 `e3806f07d68ef65d` · **模块内 12 项六维天花板机检**（CARF-R；13 个提升组合壳由 pyside-orbit 守）
> 本页由 `scripts/gen_apidocs.py` 自动生成，**禁止手工编辑**。

12 个组合根容器按语义分为 5 类；每个容器都由 ≥2 个已导出公共类型组合、一律 `property alias` 槽位、只 emit 不自写宿主状态。

## 主导航（4）

| 组件 | 说明 | Props | Slots | Signals | 文档 |
|---|---|---|---|---|---|
| [NovaDualSide](NovaDualSide.md) | 双侧边工作台 | 7 | 5 | 2 | [API 页](NovaDualSide.md) |
| [NovaSidebar](NovaSidebar.md) | 侧边导航工作台 | 9 | 5 | 1 | [API 页](NovaSidebar.md) |
| [NovaTabShell](NovaTabShell.md) | 标签页工作台 | 4 | 4 | 3 | [API 页](NovaTabShell.md) |
| [NovaTopNavigation](NovaTopNavigation.md) | 顶部导航工作台 | 6 | 5 | 1 | [API 页](NovaTopNavigation.md) |

## 多栏工作台（3）

| 组件 | 说明 | Props | Slots | Signals | 文档 |
|---|---|---|---|---|---|
| [NovaCardGrid](NovaCardGrid.md) | 卡片网格壳 | 5 | 4 | 0 | [API 页](NovaCardGrid.md) |
| [NovaCompare](NovaCompare.md) | 双栏对比壳 | 6 | 5 | 1 | [API 页](NovaCompare.md) |
| [NovaThreeColumn](NovaThreeColumn.md) | 三栏工作台 | 7 | 6 | 1 | [API 页](NovaThreeColumn.md) |

## 浮层容器（2）

| 组件 | 说明 | Props | Slots | Signals | 文档 |
|---|---|---|---|---|---|
| [NovaDrawerPanel](NovaDrawerPanel.md) | 侧边滑出面板壳 | 9 | 3 | 1 | [API 页](NovaDrawerPanel.md) |
| [NovaModal](NovaModal.md) | 模态弹窗壳 | 8 | 3 | 1 | [API 页](NovaModal.md) |

## 独立页壳（1）

| 组件 | 说明 | Props | Slots | Signals | 文档 |
|---|---|---|---|---|---|
| [NovaBlankPage](NovaBlankPage.md) | 纯净单页壳 | 5 | 4 | 0 | [API 页](NovaBlankPage.md) |

## 未分类（2）

| 组件 | 说明 | Props | Slots | Signals | 文档 |
|---|---|---|---|---|---|
| [NovaMediaPlayer](NovaMediaPlayer.md) |  | 14 | 0 | 8 | [API 页](NovaMediaPlayer.md) |
| [NovaWindow](NovaWindow.md) |  | 9 | 0 | 3 | [API 页](NovaWindow.md) |

## 契约基线

- **CC-1~CC-8** 组合态一致性契约（组合宪法 1.0.0 第 9 章）
- **NovaTheme** 唯一令牌源 · **NovaMotion** 唯一动效门面（CC-3）
- `property alias` 槽位 + 注入顶层 `anchors.fill: parent`（CC-6）
- `_` 私有成员不进冻结面；公共 API 逐字不变（161 类型）

## 相关

- [36 张三态装配图索引](showcase.md)
- [已迁往 pyside-orbit 的 14 个类型（1.19.0 起本模块不再提供）](MIGRATED_TO_ORBIT.md)
- [CARF-R 销号台账](../prescript/AUDIT_CEILING.md)
- [组件清单（161 项）](../COMPONENT_LIST.md)
- [API 冻结清单](../API_FREEZE.md)
