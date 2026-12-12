# -*- coding: utf-8 -*-
"""把 WebFetch 逐字取回的 Quasar dev QStepper 13 份 .vue 落盘留档。

法源链不悬空：os.path.getsize == GitHub Contents API size，
并以 git blob SHA-1 做逐字校验。源文件为 LF，用 newline="" 避免换行转换。
"""
import os
import json
import hashlib
from pathlib import Path

SRC: dict[str, str] = {}

SRC["AlternativeLabels.vue"] = '''<template>
  <div class="q-pa-md">
    <q-stepper
      v-model="step"
      ref="stepperRef"
      alternative-labels
      color="primary"
      animated
    >
      <q-step
        :name="1"
        title="Select campaign settings"
        icon="settings"
        :done="step > 1"
      >
        For each ad campaign that you create, you can control how much you're
        willing to spend on clicks and conversions, which networks and
        geographical locations you want your ads to show on, and more.
      </q-step>

      <!-- #region -->
      <q-step
        :name="2"
        title="Create an ad group"
        caption="Optional"
        icon="create_new_folder"
        :done="step > 2"
      >
        An ad group contains one or more ads which target a shared set of
        keywords.
      </q-step>

      <q-step :name="3" title="Create an ad" icon="add_comment">
        Try out different ad text to see what brings in the most customers, and
        learn how to enhance your ads using features like ad extensions. If you
        run into any problems with your ads, find out how to tell if they're
        running and how to resolve approval issues.
      </q-step>
      <!-- #endregion -->

      <template #navigation>
        <q-stepper-navigation>
          <q-btn
            @click="$refs.stepperRef.next()"
            color="primary"
            :label="step === 3 ? 'Finish' : 'Continue'"
          />
          <q-btn
            v-if="step > 1"
            flat
            color="primary"
            @click="$refs.stepperRef.previous()"
            label="Back"
            class="q-ml-sm"
          />
        </q-stepper-navigation>
      </template>
    </q-stepper>
  </div>
</template>

<script setup>
import { ref } from 'vue'

const step = ref(1)
</script>
'''

SRC["Coloring.vue"] = '''<template>
  <div class="q-pa-md">
    <q-stepper
      v-model="step"
      ref="stepperRef"
      animated
      done-color="deep-orange"
      active-color="purple"
      inactive-color="secondary"
    >
      <q-step
        :name="1"
        title="Select campaign settings"
        icon="settings"
        :done="step > 1"
      >
        For each ad campaign that you create, you can control how much you're
        willing to spend on clicks and conversions, which networks and
        geographical locations you want your ads to show on, and more.
      </q-step>

      <!-- #region -->
      <q-step
        :name="2"
        title="Create an ad group"
        caption="Optional"
        icon="create_new_folder"
        :done="step > 2"
      >
        An ad group contains one or more ads which target a shared set of
        keywords.
      </q-step>

      <q-step :name="3" title="Create an ad" icon="add_comment">
        Try out different ad text to see what brings in the most customers, and
        learn how to enhance your ads using features like ad extensions. If you
        run into any problems with your ads, find out how to tell if they're
        running and how to resolve approval issues.
      </q-step>
      <!-- #endregion -->

      <template #navigation>
        <q-stepper-navigation>
          <q-btn
            @click="$refs.stepperRef.next()"
            color="deep-orange"
            :label="step === 3 ? 'Finish' : 'Continue'"
          />
          <q-btn
            v-if="step > 1"
            flat
            color="deep-orange"
            @click="$refs.stepperRef.previous()"
            label="Back"
            class="q-ml-sm"
          />
        </q-stepper-navigation>
      </template>
    </q-stepper>
  </div>
</template>

<script setup>
import { ref } from 'vue'

const step = ref(1)
</script>
'''

SRC["Contracted.vue"] = '''<template>
  <div class="q-pa-md">
    <q-stepper
      v-model="step"
      ref="stepperRef"
      contracted
      color="primary"
      animated
    >
      <q-step
        :name="1"
        title="Select campaign settings"
        icon="settings"
        :done="step > 1"
      >
        For each ad campaign that you create, you can control how much you're
        willing to spend on clicks and conversions, which networks and
        geographical locations you want your ads to show on, and more.
      </q-step>

      <!-- #region -->
      <q-step
        :name="2"
        title="Create an ad group"
        caption="Optional"
        icon="create_new_folder"
        :done="step > 2"
      >
        An ad group contains one or more ads which target a shared set of
        keywords.
      </q-step>

      <q-step :name="3" title="Create an ad" icon="add_comment">
        Try out different ad text to see what brings in the most customers, and
        learn how to enhance your ads using features like ad extensions. If you
        run into any problems with your ads, find out how to tell if they're
        running and how to resolve approval issues.
      </q-step>
      <!-- #endregion -->

      <template #navigation>
        <q-stepper-navigation>
          <q-btn
            @click="$refs.stepperRef.next()"
            color="primary"
            :label="step === 3 ? 'Finish' : 'Continue'"
          />
          <q-btn
            v-if="step > 1"
            flat
            color="primary"
            @click="$refs.stepperRef.previous()"
            label="Back"
            class="q-ml-sm"
          />
        </q-stepper-navigation>
      </template>
    </q-stepper>
  </div>
</template>

<script setup>
import { ref } from 'vue'

const step = ref(1)
</script>
'''

SRC["Dark.vue"] = '''<template>
  <div class="q-pa-md">
    <q-stepper
      v-model="step"
      ref="stepperRef"
      dark
      class="bg-grey-9"
      active-color="deep-orange"
      done-color="secondary"
      animated
    >
      <q-step
        :name="1"
        title="Select campaign settings"
        icon="settings"
        :done="step > 1"
      >
        For each ad campaign that you create, you can control how much you're
        willing to spend on clicks and conversions, which networks and
        geographical locations you want your ads to show on, and more.
      </q-step>

      <!-- #region -->
      <q-step
        :name="2"
        title="Create an ad group"
        caption="Optional"
        icon="create_new_folder"
        :done="step > 2"
      >
        An ad group contains one or more ads which target a shared set of
        keywords.
      </q-step>

      <q-step :name="3" title="Create an ad" icon="add_comment">
        Try out different ad text to see what brings in the most customers, and
        learn how to enhance your ads using features like ad extensions. If you
        run into any problems with your ads, find out how to tell if they're
        running and how to resolve approval issues.
      </q-step>
      <!-- #endregion -->

      <template #navigation>
        <q-stepper-navigation>
          <q-btn
            @click="$refs.stepperRef.next()"
            color="deep-orange"
            :label="step === 3 ? 'Finish' : 'Continue'"
          />
          <q-btn
            v-if="step > 1"
            flat
            color="deep-orange"
            @click="$refs.stepperRef.previous()"
            label="Back"
            class="q-ml-sm"
          />
        </q-stepper-navigation>
      </template>
    </q-stepper>
  </div>
</template>

<script setup>
import { ref } from 'vue'

const step = ref(1)
</script>
'''

SRC["HeaderClass.vue"] = '''<template>
  <div class="q-pa-md">
    <q-stepper
      v-model="step"
      ref="stepperRef"
      color="primary"
      header-class="text-bold"
      animated
    >
      <q-step
        :name="1"
        title="Select campaign settings"
        icon="settings"
        :done="step > 1"
      >
        For each ad campaign that you create, you can control how much you're
        willing to spend on clicks and conversions, which networks and
        geographical locations you want your ads to show on, and more.
      </q-step>

      <!-- #region -->
      <q-step
        :name="2"
        title="Create an ad group"
        caption="Optional"
        icon="create_new_folder"
        :done="step > 2"
      >
        An ad group contains one or more ads which target a shared set of
        keywords.
      </q-step>

      <q-step :name="3" title="Ad template" icon="assignment" disable>
        This step won't show up because it is disabled.
      </q-step>

      <q-step :name="4" title="Create an ad" icon="add_comment">
        Try out different ad text to see what brings in the most customers, and
        learn how to enhance your ads using features like ad extensions. If you
        run into any problems with your ads, find out how to tell if they're
        running and how to resolve approval issues.
      </q-step>
      <!-- #endregion -->

      <template #navigation>
        <q-stepper-navigation>
          <q-btn
            @click="$refs.stepperRef.next()"
            color="primary"
            :label="step === 4 ? 'Finish' : 'Continue'"
          />
          <q-btn
            v-if="step > 1"
            flat
            color="primary"
            @click="$refs.stepperRef.previous()"
            label="Back"
            class="q-ml-sm"
          />
        </q-stepper-navigation>
      </template>
    </q-stepper>
  </div>
</template>

<script setup>
import { ref } from 'vue'

const step = ref(1)
</script>
'''

SRC["LinearNavigation.vue"] = '''<template>
  <div class="q-pa-md">
    <q-btn
      label="Reset"
      push
      color="white"
      text-color="primary"
      @click="step = 1"
      class="q-mb-md"
    />

    <q-stepper v-model="step" header-nav color="primary" animated>
      <q-step
        :name="1"
        title="Select campaign settings"
        icon="settings"
        :done="step > 1"
        :header-nav="step > 1"
      >
        For each ad campaign that you create, you can control how much you're
        willing to spend on clicks and conversions, which networks and
        geographical locations you want your ads to show on, and more.

        <q-stepper-navigation>
          <q-btn
            @click="
              () => {
                done1 = true
                step = 2
              }
            "
            color="primary"
            label="Continue"
          />
        </q-stepper-navigation>
      </q-step>

      <q-step
        :name="2"
        title="Create an ad group"
        caption="Optional"
        icon="create_new_folder"
        :done="step > 2"
        :header-nav="step > 2"
      >
        An ad group contains one or more ads which target a shared set of
        keywords.

        <q-stepper-navigation>
          <q-btn
            @click="
              () => {
                done2 = true
                step = 3
              }
            "
            color="primary"
            label="Continue"
          />
          <q-btn
            flat
            @click="step = 1"
            color="primary"
            label="Back"
            class="q-ml-sm"
          />
        </q-stepper-navigation>
      </q-step>

      <q-step
        :name="3"
        title="Create an ad"
        icon="add_comment"
        :header-nav="step > 3"
      >
        Try out different ad text to see what brings in the most customers, and
        learn how to enhance your ads using features like ad extensions. If you
        run into any problems with your ads, find out how to tell if they're
        running and how to resolve approval issues.

        <q-stepper-navigation>
          <q-btn color="primary" @click="done3 = true" label="Finish" />
          <q-btn
            flat
            @click="step = 2"
            color="primary"
            label="Back"
            class="q-ml-sm"
          />
        </q-stepper-navigation>
      </q-step>
    </q-stepper>
  </div>
</template>

<script setup>
import { ref } from 'vue'

const step = ref(1)
</script>
'''

SRC["MessageSlot.vue"] = '''<template>
  <div class="q-pa-md">
    <q-stepper v-model="step" ref="stepperRef" color="primary" animated>
      <q-step
        :name="1"
        title="Select campaign settings"
        icon="settings"
        :done="step > 1"
        style="min-height: 200px"
      >
        For each ad campaign that you create, you can control how much you're
        willing to spend on clicks and conversions, which networks and
        geographical locations you want your ads to show on, and more.
      </q-step>

      <!-- #region -->
      <q-step
        :name="2"
        title="Create an ad group"
        caption="Optional"
        icon="create_new_folder"
        :done="step > 2"
        style="min-height: 200px"
      >
        An ad group contains one or more ads which target a shared set of
        keywords.
      </q-step>

      <q-step
        :name="3"
        title="Ad template"
        icon="assignment"
        disable
        style="min-height: 200px"
      >
        This step won't show up because it is disabled.
      </q-step>

      <q-step
        :name="4"
        title="Create an ad"
        icon="add_comment"
        style="min-height: 200px"
      >
        Try out different ad text to see what brings in the most customers, and
        learn how to enhance your ads using features like ad extensions. If you
        run into any problems with your ads, find out how to tell if they're
        running and how to resolve approval issues.
      </q-step>
      <!-- #endregion -->

      <template #navigation>
        <q-stepper-navigation>
          <q-btn
            @click="$refs.stepperRef.next()"
            color="primary"
            :label="step === 4 ? 'Finish' : 'Continue'"
          />
          <q-btn
            v-if="step > 1"
            flat
            color="primary"
            @click="$refs.stepperRef.previous()"
            label="Back"
            class="q-ml-sm"
          />
        </q-stepper-navigation>
      </template>

      <template #message>
        <q-banner v-if="step === 1" class="bg-purple-8 text-white q-px-lg">
          Campaign settings are important...
        </q-banner>
        <q-banner v-else-if="step === 2" class="bg-orange-8 text-white q-px-lg">
          The ad group helps you to...
        </q-banner>
        <q-banner v-else-if="step === 3" class="bg-green-8 text-white q-px-lg">
          The Ad template is disabled - this won't be displayed
        </q-banner>
        <q-banner v-else class="bg-blue-8 text-white q-px-lg">
          The final step is creating the ad...
        </q-banner>
      </template>
    </q-stepper>
  </div>
</template>

<script setup>
import { ref } from 'vue'

const step = ref(1)
</script>
'''

SRC["NonLinearNavigation.vue"] = '''<template>
  <div class="q-pa-md">
    <q-btn
      label="Reset"
      push
      color="white"
      text-color="primary"
      @click="reset"
      class="q-mb-md"
    />

    <q-stepper v-model="step" header-nav color="primary" animated>
      <q-step
        :name="1"
        title="Select campaign settings"
        icon="settings"
        :done="done1"
      >
        For each ad campaign that you create, you can control how much you're
        willing to spend on clicks and conversions, which networks and
        geographical locations you want your ads to show on, and more.

        <q-stepper-navigation>
          <q-btn
            @click="
              () => {
                done1 = true
                step = 2
              }
            "
            color="primary"
            label="Continue"
          />
        </q-stepper-navigation>
      </q-step>

      <q-step
        :name="2"
        title="Create an ad group"
        caption="Optional"
        icon="create_new_folder"
        :done="done2"
      >
        An ad group contains one or more ads which target a shared set of
        keywords.

        <q-stepper-navigation>
          <q-btn
            @click="
              () => {
                done2 = true
                step = 3
              }
            "
            color="primary"
            label="Continue"
          />
          <q-btn
            flat
            @click="step = 1"
            color="primary"
            label="Back"
            class="q-ml-sm"
          />
        </q-stepper-navigation>
      </q-step>

      <q-step :name="3" title="Create an ad" icon="add_comment" :done="done3">
        Try out different ad text to see what brings in the most customers, and
        learn how to enhance your ads using features like ad extensions. If you
        run into any problems with your ads, find out how to tell if they're
        running and how to resolve approval issues.

        <q-stepper-navigation>
          <q-btn color="primary" @click="done3 = true" label="Finish" />
          <q-btn
            flat
            @click="step = 2"
            color="primary"
            label="Back"
            class="q-ml-sm"
          />
        </q-stepper-navigation>
      </q-step>
    </q-stepper>
  </div>
</template>

<script setup>
import { ref } from 'vue'

const step = ref(1)
const done1 = ref(false)
const done2 = ref(false)
const done3 = ref(false)

function reset() {
  done1.value = false
  done2.value = false
  done3.value = false
  step.value = 1
}
</script>
'''

SRC["Prefix.vue"] = '''<template>
  <div class="q-pa-md">
    <q-stepper v-model="step" ref="stepperRef" animated active-color="purple">
      <q-step :name="1" prefix="1" title="Select campaign settings">
        For each ad campaign that you create, you can control how much you're
        willing to spend on clicks and conversions, which networks and
        geographical locations you want your ads to show on, and more.
      </q-step>

      <!-- #region -->
      <q-step
        :name="2"
        prefix="2"
        title="Create an ad group"
        caption="Optional"
      >
        An ad group contains one or more ads which target a shared set of
        keywords.
      </q-step>

      <q-step :name="3" prefix="3" title="Create an ad">
        Try out different ad text to see what brings in the most customers, and
        learn how to enhance your ads using features like ad extensions. If you
        run into any problems with your ads, find out how to tell if they're
        running and how to resolve approval issues.
      </q-step>
      <!-- #endregion -->

      <template #navigation>
        <q-stepper-navigation>
          <q-btn
            @click="$refs.stepperRef.next()"
            color="deep-orange"
            :label="step === 3 ? 'Finish' : 'Continue'"
          />
          <q-btn
            v-if="step > 1"
            flat
            color="deep-orange"
            @click="$refs.stepperRef.previous()"
            label="Back"
            class="q-ml-sm"
          />
        </q-stepper-navigation>
      </template>
    </q-stepper>
  </div>
</template>

<script setup>
import { ref } from 'vue'

const step = ref(1)
</script>
'''

SRC["Responsive.vue"] = '''<template>
  <div class="q-pa-md">
    <q-stepper
      v-model="step"
      :vertical="$q.screen.lt.md"
      color="primary"
      animated
    >
      <q-step :name="1" title="Pick a plan" icon="settings" :done="step > 1">
        <q-option-group v-model="plan" :options="planOptions" color="primary" />

        <q-stepper-navigation>
          <q-btn @click="step = 2" color="primary" label="Continue" />
        </q-stepper-navigation>
      </q-step>

      <q-step :name="2" title="Your details" icon="person" :done="step > 2">
        <q-input v-model="name" label="Name" filled style="max-width: 300px" />

        <q-stepper-navigation>
          <q-btn @click="step = 3" color="primary" label="Continue" />
          <q-btn
            flat
            @click="step = 1"
            color="primary"
            label="Back"
            class="q-ml-sm"
          />
        </q-stepper-navigation>
      </q-step>

      <q-step :name="3" title="Review" icon="check">
        Plan: {{ plan }}, name: {{ name || '(none)' }}

        <q-stepper-navigation>
          <q-btn color="primary" label="Finish" />
          <q-btn
            flat
            @click="step = 2"
            color="primary"
            label="Back"
            class="q-ml-sm"
          />
        </q-stepper-navigation>
      </q-step>
    </q-stepper>
  </div>
</template>

<script setup>
import { ref } from 'vue'

const step = ref(1)
const plan = ref('basic')
const name = ref('')

const planOptions = [
  { label: 'Basic', value: 'basic' },
  { label: 'Pro', value: 'pro' },
  { label: 'Enterprise', value: 'enterprise' }
]
</script>
'''

SRC["StepError.vue"] = '''<template>
  <div class="q-pa-md">
    <q-stepper
      v-model="step"
      ref="stepperRef"
      color="primary"
      header-nav
      animated
    >
      <q-step
        :name="1"
        title="Select campaign settings"
        icon="settings"
        :error="step < 3"
        :done="step > 1"
      >
        For each ad campaign that you create, you can control how much you're
        willing to spend on clicks and conversions, which networks and
        geographical locations you want your ads to show on, and more.
      </q-step>

      <!-- #region -->
      <q-step
        :name="2"
        title="Create an ad group"
        caption="Optional"
        icon="create_new_folder"
        :done="step > 2"
      >
        An ad group contains one or more ads which target a shared set of
        keywords.
      </q-step>

      <q-step :name="3" title="Create an ad" icon="add_comment">
        Try out different ad text to see what brings in the most customers, and
        learn how to enhance your ads using features like ad extensions. If you
        run into any problems with your ads, find out how to tell if they're
        running and how to resolve approval issues.
      </q-step>
      <!-- #endregion -->

      <template #navigation>
        <q-stepper-navigation>
          <q-btn
            @click="$refs.stepperRef.next()"
            color="primary"
            :label="step === 3 ? 'Finish' : 'Continue'"
          />
          <q-btn
            v-if="step > 1"
            flat
            color="primary"
            @click="$refs.stepperRef.previous()"
            label="Back"
            class="q-ml-sm"
          />
        </q-stepper-navigation>
      </template>
    </q-stepper>
  </div>
</template>

<script setup>
import { ref } from 'vue'

const step = ref(2)
</script>
'''

SRC["TypeHorizontal.vue"] = '''<template>
  <div class="q-pa-md">
    <q-stepper v-model="step" ref="stepperRef" color="primary" animated>
      <q-step
        :name="1"
        title="Select campaign settings"
        icon="settings"
        :done="step > 1"
      >
        For each ad campaign that you create, you can control how much you're
        willing to spend on clicks and conversions, which networks and
        geographical locations you want your ads to show on, and more.
      </q-step>

      <!-- #region -->
      <q-step
        :name="2"
        title="Create an ad group"
        caption="Optional"
        icon="create_new_folder"
        :done="step > 2"
      >
        An ad group contains one or more ads which target a shared set of
        keywords.
      </q-step>

      <q-step :name="3" title="Ad template" icon="assignment" disable>
        This step won't show up because it is disabled.
      </q-step>

      <q-step :name="4" title="Create an ad" icon="add_comment">
        Try out different ad text to see what brings in the most customers, and
        learn how to enhance your ads using features like ad extensions. If you
        run into any problems with your ads, find out how to tell if they're
        running and how to resolve approval issues.
      </q-step>
      <!-- #endregion -->

      <template #navigation>
        <q-stepper-navigation>
          <q-btn
            @click="$refs.stepperRef.next()"
            color="primary"
            :label="step === 4 ? 'Finish' : 'Continue'"
          />
          <q-btn
            v-if="step > 1"
            flat
            color="primary"
            @click="$refs.stepperRef.previous()"
            label="Back"
            class="q-ml-sm"
          />
        </q-stepper-navigation>
      </template>
    </q-stepper>
  </div>
</template>

<script setup>
import { ref } from 'vue'

const step = ref(1)
</script>
'''

SRC["TypeVertical.vue"] = '''<template>
  <div class="q-pa-md">
    <q-stepper v-model="step" vertical color="primary" animated>
      <q-step
        :name="1"
        title="Select campaign settings"
        icon="settings"
        :done="step > 1"
      >
        For each ad campaign that you create, you can control how much you're
        willing to spend on clicks and conversions, which networks and
        geographical locations you want your ads to show on, and more.

        <q-stepper-navigation>
          <q-btn @click="step = 2" color="primary" label="Continue" />
        </q-stepper-navigation>
      </q-step>

      <q-step
        :name="2"
        title="Create an ad group"
        caption="Optional"
        icon="create_new_folder"
        :done="step > 2"
      >
        An ad group contains one or more ads which target a shared set of
        keywords.

        <q-stepper-navigation>
          <q-btn @click="step = 4" color="primary" label="Continue" />
          <q-btn
            flat
            @click="step = 1"
            color="primary"
            label="Back"
            class="q-ml-sm"
          />
        </q-stepper-navigation>
      </q-step>

      <q-step :name="3" title="Ad template" icon="assignment" disable>
        This step won't show up because it is disabled.
      </q-step>

      <q-step :name="4" title="Create an ad" icon="add_comment">
        Try out different ad text to see what brings in the most customers, and
        learn how to enhance your ads using features like ad extensions. If you
        run into any problems with your ads, find out how to tell if they're
        running and how to resolve approval issues.

        <q-stepper-navigation>
          <q-btn color="primary" label="Finish" />
          <q-btn
            flat
            @click="step = 2"
            color="primary"
            label="Back"
            class="q-ml-sm"
          />
        </q-stepper-navigation>
      </q-step>
    </q-stepper>
  </div>
</template>

<script setup>
import { ref } from 'vue'

const step = ref(1)
</script>
'''

# GitHub Contents API (ref=dev) —— 逐份 name -> (size, sha)
API: dict[str, tuple[int, str]] = {
    "AlternativeLabels.vue": (1803, "c01b0a5dc057fb2b0b4e1c59036b893bed3c41cb"),
    "Coloring.vue": (1856, "ab0f09a0c6937dd98135105d2cfe62b6ce7513da"),
    "Contracted.vue": (1795, "8b52c96c3b0ee23278df17db8dc43301ea5e4b0e"),
    "Dark.vue": (1861, "8d740c799194d5ef82f061f53b5537074b4c2773"),
    "HeaderClass.vue": (1953, "22094f7aee949b9297480dd612e76ecbd0eced6e"),
    "LinearNavigation.vue": (2495, "398b93ceff9eaac3efb524ee230e0bdd0185524b"),
    "MessageSlot.vue": (2719, "d1dde8c13f2ec51ffaf820138e7195dd5e9d24a2"),
    "NonLinearNavigation.vue": (2556, "74d775bb35c0f5dd0dc6537d86d126cc476026cc"),
    "Prefix.vue": (1655, "8905508acd0d9f8e7e7fed12fb4252e9bdaabd3d"),
    "Responsive.vue": (1625, "c3efaee28c443e1f99241ca1b3ff72db60e0a14b"),
    "StepError.vue": (1821, "39cd2bca31fe25f91a348358a371a829fddd308c"),
    "TypeHorizontal.vue": (1893, "7e7f4bd48ac8b02ed7f2d9c67c3562aa0c33ec61"),
    "TypeVertical.vue": (2062, "b54b487ba3b1c11d3b03eb1f068eb388ef77cbef"),
}

assert sorted(SRC) == sorted(API), "源码集合与 API 清单不一致"
assert len(SRC) == 13, "应为 13 份"

out = Path(__file__).resolve().parent
report = {}
print(f"{'name':28s} {'apiSize':>8s} {'localB':>8s} {'size':>6s} {'sha1':>6s}")
print("-" * 62)
all_ok = True
for name in sorted(SRC):
    text = SRC[name].replace("\r\n", "\n")  # 源为 LF，防御性归一
    path = out / name
    with open(path, "w", newline="", encoding="utf-8") as f:
        f.write(text)
    local_bytes = os.path.getsize(path)
    raw = path.read_bytes()
    git_sha = hashlib.sha1(b"blob %d\0" % len(raw) + raw).hexdigest()
    api_size, api_sha = API[name]
    size_hit = local_bytes == api_size
    sha_hit = git_sha == api_sha
    match = size_hit and sha_hit
    all_ok = all_ok and match
    report[name] = {
        "size": api_size,
        "sha": api_sha,
        "localBytes": local_bytes,
        "match": match,
        "localSha": git_sha,
        "sizeMatch": size_hit,
        "shaMatch": sha_hit,
    }
    print(f"{name:28s} {api_size:8d} {local_bytes:8d} "
          f"{'OK' if size_hit else 'DIFF':>6s} {'OK' if sha_hit else 'DIFF':>6s}")

(out / "_sizes.json").write_text(
    json.dumps(report, indent=2, ensure_ascii=False) + "\n", encoding="utf-8"
)

ok = sum(1 for v in report.values() if v["match"])
print("-" * 62)
print(f"逐字吻合 {ok}/{len(SRC)}  ({100.0 * ok / len(SRC):.0f}%)")
if not all_ok:
    for name, v in report.items():
        if not v["match"]:
            print(f"  !! {name}: api={v['size']} local={v['localBytes']} "
                  f"sha={v['sha']} localSha={v['localSha']}")
assert all_ok, "存在未逐字吻合的文件，须重取修正"
