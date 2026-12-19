---
title: oh-tabs-page - Tabbed page
component: oh-tabs-page
label: Tabbed page
description: Displays pages in a tabbed layout
source: https://github.com/openhab/openhab-webui/edit/main/bundles/org.openhab.ui/doc/components/oh-tabs-page.md
prev: /docs/ui/components/
head:
  - - meta
    - property: og:title
      content: "oh-tabs-page - Tabbed page"
  - - meta
    - property: og:description
      content: "Displays pages in a tabbed layout"
---

# oh-tabs-page - Tabbed page

[[toc]]

<!-- Note: you can overwrite the definition-provided description and add your own intro/additional sections instead -->
<!-- DO NOT REMOVE the following comments if you intend to keep the definition-provided description -->
<!-- GENERATED componentDescription -->
Displays pages in a tabbed layout
<!-- GENERATED /componentDescription -->

Add one [`oh-tab`](./oh-tab.md) to the page's default slot for each tab, and select the page that tab should display.

## Configuration

<!-- DO NOT REMOVE the following comments -->
<!-- GENERATED props -->
### Appearance
<div class="props">
<PropGroup name="appearance" label="Appearance">
<PropBlock type="BOOLEAN" name="hideNavbar" label="Hide Navigation bar">
  <PropDescription>
    Hide navigation bar on top when page is displayed (You can additionally hide the sidebar using its pin icon) (default false)
  </PropDescription>
</PropBlock>
<PropBlock type="BOOLEAN" name="hideSidebarIcon" label="Hide Sidebar Icon">
  <PropDescription>
    Don't show a menu icon in the top left corner when the sidebar is closed (default false)
  </PropDescription>
</PropBlock>
<PropBlock type="BOOLEAN" name="showFullscreenIcon" label="Show Fullscreen Icon">
  <PropDescription>
    Show a fullscreen icon on the top right corner (default false)
  </PropDescription>
</PropBlock>
</PropGroup>
</div>


<!-- GENERATED /props -->

## Tabs

Each child `oh-tab` has a title and can have an icon or badge. Its `page` setting selects an existing page to display; `pageConfig` passes configuration parameters to that page. See the [`oh-tab` reference](./oh-tab.md) for all tab options.

## Example

```yaml
component: oh-tabs-page
config:
  label: Home
slots:
  default:
    - component: oh-tab
      config:
        title: Overview
        icon: f7:house
        page: page:overview
    - component: oh-tab
      config:
        title: Energy
        icon: f7:bolt
        page: page:energy
```

Replace `overview` and `energy` with the UIDs of pages in your openHAB UI.

<EditPageLink/>
