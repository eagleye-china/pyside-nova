# pyside-nova Documentation

> 本页由 `scripts/gen_apidocs.py` 从冻结事实源自动生成，**禁止手工编辑**；重跑生成器即可同步。

**English coverage:** 5 pages (home, components, playground, layout builder, community). The remaining documentation is currently available in Chinese only; use the language switcher in the header to return to the Chinese site.

pyside-nova **1.19.0 GA** is an enterprise PySide6 / QML component library with **161 exported types**, including **12 composite root containers** (12/12 CARF ceiling sign-off). Public API fingerprint `e3806f07d68ef65d` is frozen.

## Quick start

```bash
pip install pyside-nova==1.19.0
python examples/gallery_launch.py   # 24-page local component gallery
```

```qml
import QtQuick
import Nova.Composite.LayoutShell

NovaDesktop {
    anchors.fill: parent
}
```

## Explore

- [12 composite root containers](components.md) (full per-component API pages are in Chinese)
- [Online playground](playground.md) · [Layout Builder](layout-builder.md)
- [Community](community.md) · [Chinese documentation home](../index.md)
- [GitHub](https://github.com/eagleye-china/pyside-nova) · [PyPI](https://pypi.org/project/pyside-nova/)
