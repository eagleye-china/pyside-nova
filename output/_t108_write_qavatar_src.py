# -*- coding: utf-8 -*-
"""留档 Quasar dev 分支 docs/src/examples/QAvatar/*.vue 逐字源码。"""
import hashlib
import json
import os

ROOT = os.path.dirname(os.path.abspath(__file__))
OUT = os.path.join(ROOT, "_qavatar_src")
os.makedirs(OUT, exist_ok=True)

FILES = {}

FILES["Basic.vue"] = """<template>
  <div class="q-pa-md q-gutter-sm">
    <q-avatar color="red" text-color="white" icon="directions" />
    <q-avatar color="primary" text-color="white">J</q-avatar>
    <q-avatar
      size="100px"
      font-size="52px"
      color="teal"
      text-color="white"
      icon="directions"
    />
    <q-avatar size="24px" color="orange">J</q-avatar>
    <q-avatar>
      <img alt="User avatar" src="https://cdn.quasar.dev/img/avatar.png" />
    </q-avatar>
  </div>
</template>
"""

FILES["Integrated.vue"] = """<template>
  <div class="q-pa-md q-gutter-y-md">
    <div class="q-gutter-sm">
      <q-chip>
        <q-avatar color="red" text-color="white">50</q-avatar>
        Emails
      </q-chip>
      <q-chip>
        <q-avatar>
          <img
            alt="User avatar"
            src="https://cdn.quasar.dev/img/boy-avatar.png"
          />
        </q-avatar>
        John
      </q-chip>
    </div>

    <div class="q-gutter-x-sm">
      <q-btn round color="white">
        <q-avatar size="28px">
          <img alt="Quasar" src="https://cdn.quasar.dev/logo-v2/svg/logo.svg" />
        </q-avatar>
      </q-btn>
      <!-- #region -->
      <q-btn round color="white">
        <q-avatar size="32px">
          <img alt="Quasar" src="https://cdn.quasar.dev/logo-v2/svg/logo.svg" />
        </q-avatar>
      </q-btn>
      <!-- #endregion -->
      <q-btn round color="white">
        <q-avatar size="40px">
          <img alt="Quasar" src="https://cdn.quasar.dev/logo-v2/svg/logo.svg" />
        </q-avatar>
      </q-btn>
    </div>

    <q-item clickable v-ripple>
      <q-item-section side>
        <q-avatar rounded size="48px">
          <img alt="User avatar" src="https://cdn.quasar.dev/img/avatar.png" />
          <q-badge floating color="teal">new</q-badge>
        </q-avatar>
      </q-item-section>
      <q-item-section>
        <q-item-label>Mary</q-item-label>
        <q-item-label caption>2 new messages</q-item-label>
      </q-item-section>
      <q-item-section side> 3 min ago </q-item-section>
    </q-item>

    <q-banner rounded class="bg-primary text-white">
      <template #avatar>
        <q-avatar icon="signal_wifi_off" color="white" text-color="primary" />
      </template>

      You have lost connection to the internet. This app is offline.

      <template #action>
        <q-btn flat color="white" label="Turn ON Wifi" />
      </template>
    </q-banner>
  </div>
</template>
"""

FILES["Overlapping.vue"] = """<template>
  <div class="q-pa-md q-gutter-sm" style="height: 80px">
    <q-avatar
      v-for="n in 5"
      :key="n"
      size="40px"
      class="overlapping"
      :style="`left: ${n * 25}px`"
    >
      <img
        alt="User avatar"
        :src="`https://cdn.quasar.dev/img/avatar${n + 1}.jpg`"
      />
    </q-avatar>
  </div>
</template>

<style lang="sass" scoped>
.overlapping
  border: 2px solid white
  position: absolute
</style>
"""

FILES["Rounded.vue"] = """<template>
  <div class="q-pa-md q-gutter-sm">
    <q-avatar rounded color="red" text-color="white" icon="directions" />
    <q-avatar rounded color="primary" text-color="white">J</q-avatar>
    <q-avatar
      rounded
      size="100px"
      font-size="82px"
      color="teal"
      text-color="white"
      icon="directions"
    />
    <q-avatar rounded size="24px" color="orange">J</q-avatar>
    <q-avatar rounded>
      <img alt="User avatar" src="https://cdn.quasar.dev/img/avatar.png" />
    </q-avatar>
  </div>
</template>
"""

FILES["Square.vue"] = """<template>
  <div class="q-pa-md q-gutter-sm">
    <q-avatar square color="red" text-color="white" icon="directions" />
    <q-avatar square color="primary" text-color="white">J</q-avatar>
    <q-avatar
      square
      size="100px"
      font-size="82px"
      color="teal"
      text-color="white"
      icon="directions"
    />
    <q-avatar square size="24px" color="orange">J</q-avatar>
    <q-avatar square>
      <img alt="User avatar" src="https://cdn.quasar.dev/img/avatar.png" />
    </q-avatar>
  </div>
</template>
"""

FILES["Squarish.vue"] = """<template>
  <div class="q-pa-md q-gutter-sm">
    <q-avatar
      size="32px"
      font-size="26px"
      color="primary"
      text-color="grey-4"
      square
    >
      <span>D</span>
    </q-avatar>
    <q-avatar
      size="32px"
      color="teal"
      text-color="grey-4"
      icon="wifi"
      rounded
    />
  </div>
</template>
"""

FILES["StandardSizes.vue"] = """<template>
  <div class="q-pa-md q-gutter-sm">
    <q-avatar
      v-for="size in ['xs', 'sm', 'md', 'lg', 'xl']"
      :key="size"
      :size="size"
      color="primary"
      text-color="white"
      icon="directions"
    />
  </div>
</template>
"""

EXPECT = {
    "Basic.vue": (488, "d6725ecc558d4ef17bb36a7af9b2476b92593278"),
    "Integrated.vue": (1919, "93513b7f5c49ea2798925924ac6ba1124c4fe3d2"),
    "Overlapping.vue": (446, "15f84a1f9ae5ba9c3399411ddcf9fd03f00b19f7"),
    "Rounded.vue": (534, "74fc938df38c0e4dc9dc4f94302231b9e0b810a9"),
    "Square.vue": (529, "5b1e28cc63a91ffc7519b302077bf4f625435460"),
    "Squarish.vue": (343, "de9e54889e0c4ecc8d721888f0693b43fedb17fa"),
    "StandardSizes.vue": (250, "6bd38731bb60bec2dbccbb186f855a0d61ee27bc"),
}

report = {}
for name, text in FILES.items():
    path = os.path.join(OUT, name)
    data = text.encode("utf-8")
    with open(path, "w", newline="", encoding="utf-8") as f:
        f.write(text)
    size = os.path.getsize(path)
    with open(path, "rb") as f:
        raw = f.read()
    sha = hashlib.sha1(b"blob %d\0" % len(raw) + raw).hexdigest()
    exp_size, exp_sha = EXPECT[name]
    report[name] = {
        "size": exp_size,
        "sha": exp_sha,
        "localBytes": size,
        "localSha": sha,
        "match": size == exp_size,
        "shaMatch": sha == exp_sha,
    }

with open(os.path.join(OUT, "_sizes.json"), "w", newline="\n", encoding="utf-8") as f:
    json.dump(report, f, indent=2, ensure_ascii=False)
    f.write("\n")

print("%-20s %6s %10s %6s %6s %s" % ("name", "size", "localBytes", "match", "shaOK", "localSha"))
ok = 0
for name, r in report.items():
    print("%-20s %6d %10d %6s %6s %s" % (name, r["size"], r["localBytes"], r["match"], r["shaMatch"], r["localSha"][:10]))
    if r["match"] and r["shaMatch"]:
        ok += 1
print("一致: %d/%d" % (ok, len(report)))
