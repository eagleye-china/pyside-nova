# -*- coding: utf-8 -*-
FILES = {}

FILES["SlotHeaderCell.vue"] = r"""<template>
  <div class="q-pa-md">
    <q-table
      flat
      bordered
      title="Treats"
      :rows="rows"
      :columns="columns"
      row-key="name"
    >
      <template #header-cell="props">
        <q-th :props="props">
          <q-icon name="lock_open" size="1.5em" />
          {{ props.col.label }}
        </q-th>
      </template>
    </q-table>
  </div>
</template>

<script setup>
{{CORE}}
</script>
"""

FILES["StickyColumn.vue"] = r"""<template>
  <div class="q-pa-md">
    <q-table
      class="my-sticky-column-table"
      flat
      bordered
      title="Treats"
      :rows="rows"
      :columns="columns"
      row-key="name"
    />
  </div>
</template>

<script setup>
{{CORE}}
</script>

<style lang="sass">
.my-sticky-column-table
  /* specifying max-width so the example can
    highlight the sticky column on any browser window */
  max-width: 600px

  thead tr:first-child th:first-child
    /* bg color is important for th; just specify one */
    background-color: #00b4ff

  /* the tbody:not() part keeps the td rules off the hidden
    q-virtual-scroll__padding filler rows, should you also
    enable virtual-scroll; styling those breaks scrolling */
  tbody:not(.q-virtual-scroll__padding) td:first-child
    background-color: #00b4ff

  th:first-child,
  tbody:not(.q-virtual-scroll__padding) td:first-child
    position: sticky
    left: 0
    z-index: 1
    /* covers any sub-pixel gap between sticky cells */
    box-shadow: 0 -1px 0 #00b4ff
</style>
"""

FILES["StickyFooter.vue"] = r"""<template>
  <div class="q-pa-md">
    <q-table
      class="my-sticky-footer-table"
      flat
      bordered
      title="Treats"
      :rows="rows"
      :columns="columns"
      row-key="name"
    >
      <template #footer>
        <q-tr class="text-weight-bold">
          <q-td class="text-left"> Totals </q-td>
          <q-td class="text-center"> {{ totals.calories }} </q-td>
          <q-td class="text-right"> {{ totals.fat }} </q-td>
          <q-td class="text-right"> {{ totals.carbs }} </q-td>
          <q-td class="text-right"> {{ totals.protein }} </q-td>
          <q-td class="text-right"> {{ totals.sodium }} </q-td>
          <q-td colspan="2" />
        </q-tr>
      </template>
    </q-table>
  </div>
</template>

<script setup>
{{CORE}}

const totals = {}
for (const field of ['calories', 'fat', 'carbs', 'protein', 'sodium']) {
  totals[field] =
    Math.round(rows.reduce((acc, row) => acc + row[field], 0) * 100) / 100
}
</script>

<style lang="sass">
.my-sticky-footer-table
  /* height or max-height is important */
  height: 310px

  .q-table__top,
  .q-table__bottom
    background-color: #00b4ff

  tfoot tr td
    /* bg color is important for td; just specify one */
    background-color: #00b4ff
    position: sticky
    z-index: 1
    bottom: 0
    /* covers any sub-pixel gap between sticky cells */
    box-shadow: -1px 0 0 #00b4ff
</style>
"""

FILES["StickyHeader.vue"] = r"""<template>
  <div class="q-pa-md">
    <q-table
      class="my-sticky-header-table"
      flat
      bordered
      title="Treats"
      :rows="rows"
      :columns="columns"
      row-key="name"
    />
  </div>
</template>

<script setup>
{{CORE}}
</script>

<style lang="sass">
.my-sticky-header-table
  /* height or max-height is important */
  height: 310px

  .q-table__top,
  .q-table__bottom,
  thead tr:first-child th
    /* bg color is important for th; just specify one */
    background-color: #00b4ff

  thead tr th
    position: sticky
    z-index: 1
    /* covers any sub-pixel gap between sticky cells */
    box-shadow: -1px 0 0 #00b4ff
  thead tr:first-child th
    top: 0

  /* this is when the loading indicator appears */
  &.q-table--loading thead tr:last-child th
    /* height of all previous header rows */
    top: 48px

  /* prevent scrolling behind sticky top row on focus */
  tbody
    /* height of all previous header rows */
    scroll-margin-top: 48px
</style>
"""

FILES["StickyHeaderAndColumn.vue"] = r"""<template>
  <div class="q-pa-md">
    <q-table
      class="my-sticky-header-column-table"
      flat
      bordered
      title="Treats"
      :rows="rows"
      :columns="columns"
      row-key="name"
    />
  </div>
</template>

<script setup>
{{CORE}}
</script>

<style lang="sass">
.my-sticky-header-column-table
  /* height or max-height is important */
  height: 310px

  /* specifying max-width so the example can
    highlight the sticky column on any browser window */
  max-width: 600px

  /* the tbody:not() part keeps the td rules off the hidden
    q-virtual-scroll__padding filler rows, should you also
    enable virtual-scroll; styling those breaks scrolling */
  tbody:not(.q-virtual-scroll__padding) td:first-child
    /* bg color is important for td; just specify one */
    background-color: #00b4ff

  tr th
    position: sticky
    /* higher than z-index for td below */
    z-index: 2
    /* bg color is important; just specify one */
    background: #00b4ff
    /* covers any sub-pixel gap between sticky cells */
    box-shadow: -1px 0 0 #00b4ff

  /* this will be the loading indicator */
  thead tr:last-child th
    /* height of all previous header rows */
    top: 48px
    /* highest z-index */
    z-index: 3
  thead tr:first-child th
    top: 0
    z-index: 1
  tr:first-child th:first-child
    /* highest z-index */
    z-index: 3

  tbody:not(.q-virtual-scroll__padding) td:first-child
    z-index: 1
    /* covers any sub-pixel gap between sticky cells */
    box-shadow: 0 -1px 0 #00b4ff

  tbody:not(.q-virtual-scroll__padding) td:first-child, th:first-child
    position: sticky
    left: 0

  /* prevent scrolling behind sticky top row on focus */
  tbody
    /* height of all previous header rows */
    scroll-margin-top: 48px
</style>
"""
