---
title: oh-tab - Tab
component: oh-tab
label: Tab
description: Displays a widget in a tab
source: https://github.com/openhab/openhab-webui/edit/main/bundles/org.openhab.ui/doc/components/oh-tab.md
prev: /docs/ui/components/
head:
  - - meta
    - property: og:title
      content: "oh-tab - Tab"
  - - meta
    - property: og:description
      content: "Displays a widget in a tab"
---

# oh-tab - Tab

[[toc]]

<!-- Note: you can overwrite the definition-provided description and add your own intro/additional sections instead -->
<!-- DO NOT REMOVE the following comments if you intend to keep the definition-provided description -->
<!-- GENERATED componentDescription -->
Displays a widget in a tab
<!-- GENERATED /componentDescription -->

This component is used as a child of [`oh-tabs-page`](./oh-tabs-page.md). It defines a tab's label and the page displayed when the tab is selected.

## Configuration

<!-- DO NOT REMOVE the following comments -->
<!-- GENERATED props -->
### General
<div class="props">
<PropGroup label="General">
<PropBlock type="TEXT" name="title" label="Title">
  <PropDescription>
    Title of the tab
  </PropDescription>
</PropBlock>
<PropBlock type="TEXT" name="icon" label="Icon">
  <PropDescription>
    Use <code>oh:iconName</code> (<a class="external text-color-theme-alt" target="_blank" href="https://www.openhab.org/link/icons">openHAB icon</a>), <code>f7:iconName</code> (<a class="external text-color-theme-alt" target="_blank" href="https://framework7.io/icons/">Framework7 icon</a>), <code>material:iconName</code> (<a class="external text-color-theme-alt" target="_blank" href="https://jossef.github.io/material-design-icons-iconfont/">Material icon</a>) or <code>iconify:iconSet:iconName</code> (<a class="external text-color-theme-alt" target="_blank" href="https://icon-sets.iconify.design">Iconify icon</a>, requires being online if not in cache)
  </PropDescription>
</PropBlock>
<PropBlock type="TEXT" name="badge" label="Badge">
  <PropDescription>
    Badge text to display
  </PropDescription>
</PropBlock>
<PropBlock type="TEXT" name="badgeColor" label="Badge Color">
  <PropDescription>
    Color of the badge
  </PropDescription>
</PropBlock>
<PropBlock type="TEXT" name="page" label="Page" context="page">
  <PropDescription>
    Page to display
  </PropDescription>
</PropBlock>
<PropBlock type="TEXT" name="pageConfig" label="Page Configuration" context="props">
  <PropDescription>
    Parameters (props) to configure the page, if any
  </PropDescription>
</PropBlock>
</PropGroup>
</div>


<!-- GENERATED /props -->

The `page` value is a page reference in the form `page:uid`. `pageConfig` is optional and supplies parameters to the selected page.

See [`oh-tabs-page`](./oh-tabs-page.md) for a complete example.

<EditPageLink/>
