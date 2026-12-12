# -*- coding: utf-8 -*-
"""留档 Quasar dev 分支 docs/src/examples/QTable/*.vue 逐字源码并核对 API size/sha。"""
import hashlib
import json
import os
import runpy
import glob

OUT = os.path.dirname(os.path.abspath(__file__))
MANIFEST = json.load(open(os.path.join(OUT, "_manifest.json"), encoding="utf-8"))
EXPECT = {e["name"]: (e["size"], e["sha"]) for e in MANIFEST}

FILES = {}
for part in sorted(glob.glob(os.path.join(OUT, "_p*.py"))):
    d = runpy.run_path(part)
    FILES.update(d["FILES"])

# 多数示例共用完全相同的 columns + rows 数据块；从已核对 sha 的 Basic.vue 精确截取
with open(os.path.join(OUT, "Basic.vue"), "rb") as f:
    _basic = f.read().decode("utf-8")
_s = _basic.index("const columns = [")
_e = _basic.rindex("]\n</script>\n") + 2
CORE = _basic[_s:_e]

# 另一组 4 字段 rows 数据块（GridStyle / GridStyleColored / HideBottom 等共用）
with open(os.path.join(OUT, "GridStyle.vue"), "rb") as f:
    _grid = f.read().decode("utf-8")
_s4 = _grid.index("const rows = [")
_e4 = _grid.index("]\n\nconst filter = ref('')") + 2
ROWS4 = _grid[_s4:_e4]
ROWS8 = _basic[_basic.index("const rows = ["):_e]
_cole = _basic.index("\n]\n\nconst rows = [") + 3
COLS8 = _basic[_s:_cole]
CORE_DESC = ""

with open(os.path.join(OUT, "CustomSelection.vue"), "rb") as f:
    _csel = f.read().decode("utf-8")
_ds = _csel.index("const columns = [")
_de = _csel.index("\n]\n\nconst rows = [") + 3
COLS_DESC = _csel[_ds:_de]
CORE_DESC = COLS_DESC + "\n" + ROWS8
GRID_CORE = _grid[_grid.index("const columns = ["):_e4]
SEED = "const seed = [" + ROWS8[len("const rows = ["):]

with open(os.path.join(OUT, "KeyboardNavigation.vue"), "rb") as f:
    _kb = f.read().decode("utf-8")
_bs = _kb.index("const rows = [")
_be = _kb.index("\n]\n\nconst tableRef") + 3
BIGROWS = _kb[_bs:_be]
ORIGINALROWS = "const originalRows = [" + BIGROWS[len("const rows = ["):]

with open(os.path.join(OUT, "VirtscrollBasic.vue"), "rb") as f:
    _vsb = f.read().decode("utf-8")
_vs = _vsb.index("const columns = [")
_ve = _vsb.index("\n]\n\nconst seed = [") + 3
COLS_VSCROLL = _vsb[_vs:_ve]


def clean(text):
    text = text.replace("{{CORE}}\n", CORE)
    text = text.replace("{{ROWS4}}\n", ROWS4)
    text = text.replace("{{ROWS8}}\n", ROWS8)
    text = text.replace("{{COLS8}}\n", COLS8)
    text = text.replace("{{COLS_DESC}}\n", COLS_DESC)
    text = text.replace("{{CORE_DESC}}\n", CORE_DESC)
    text = text.replace("{{GRID_CORE}}\n", GRID_CORE)
    text = text.replace("{{SEED}}\n", SEED)
    text = text.replace("{{ORIGINALROWS}}\n", ORIGINALROWS)
    text = text.replace("{{COLS_VSCROLL}}\n", COLS_VSCROLL)

    """剥离 WebFetch 偶尔附加的 markdown 代码围栏。"""
    t = text
    if t.startswith("```"):
        t = t.split("\n", 1)[1] if "\n" in t else ""
    if t.rstrip().endswith("```"):
        t = t.rstrip()
        t = t[: t.rfind("```")]
        t = t.rstrip("\n") + "\n"
    return t


report = {}
for name in EXPECT:
    if name not in FILES:
        report[name] = {"size": EXPECT[name][0], "sha": EXPECT[name][1],
                        "localBytes": None, "match": False, "shaMatch": False,
                        "note": "missing"}
        continue
    text = clean(FILES[name])
    path = os.path.join(OUT, name)
    with open(path, "w", newline="", encoding="utf-8") as f:
        f.write(text)
    with open(path, "rb") as f:
        raw = f.read()
    size = os.path.getsize(path)
    sha = hashlib.sha1(b"blob %d\0" % len(raw) + raw).hexdigest()
    exp_size, exp_sha = EXPECT[name]
    report[name] = {"size": exp_size, "sha": exp_sha, "localBytes": size,
                    "localSha": sha, "match": size == exp_size,
                    "shaMatch": sha == exp_sha}

with open(os.path.join(OUT, "_sizes.json"), "w", newline="\n", encoding="utf-8") as f:
    json.dump(report, f, indent=2, ensure_ascii=False)
    f.write("\n")

print("%-32s %7s %10s %6s %7s" % ("name", "size", "localBytes", "match", "shaOK"))
ok = 0
for name in EXPECT:
    r = report[name]
    lb = r["localBytes"] if r["localBytes"] is not None else -1
    print("%-32s %7d %10d %6s %7s" % (name, r["size"], lb, r["match"], r.get("shaMatch")))
    if r["match"] and r.get("shaMatch"):
        ok += 1
bad = [n for n in EXPECT if not report[n]["match"] or not report[n].get("shaMatch")]
print("一致: %d/%d" % (ok, len(EXPECT)))
print("不一致/缺失: %s" % (", ".join(bad) if bad else "无"))
