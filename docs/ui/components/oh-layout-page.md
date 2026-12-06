---
title: oh-layout-page - Layout Page
component: oh-layout-page
label: Layout Page
description: Root component for responsive and fixed layout pages
source: https://github.com/openhab/openhab-webui/edit/main/bundles/org.openhab.ui/doc/components/oh-layout-page.md
prev: /docs/ui/components/
head:
  - - meta
    - property: og:title
      content: "oh-layout-page - Layout Page"
  - - meta
    - property: og:description
      content: "Root component for responsive and fixed layout pages"
---

# oh-layout-page - Layout Page

[[toc]]

<!-- DO NOT REMOVE the following comments -->
<!-- GENERATED componentDescription -->
Root component for responsive and fixed layout pages
<!-- GENERATED /componentDescription -->

`oh-layout-page` is the root component of a layout page. It arranges the page's widgets using a responsive layout, a fixed grid, or a fixed canvas. Choose the layout type in the page editor; the page's `config` and `slots` determine which layout is rendered.

## Configuration

Set page options in `config`. `layoutType` selects a responsive layout (the default) or a fixed layout; for a fixed layout, `fixedType` selects a grid (the default) or a canvas. The selected layout determines which content slots are used, as described below.

<!-- DO NOT REMOVE the following comments -->
<!-- GENERATED props -->
### General
<div class="props">
<PropGroup label="General">
<PropBlock type="TEXT" name="label" label="Label">
  <PropDescription>
    The user-facing page title
  </PropDescription>
</PropBlock>
<PropBlock type="TEXT" name="layoutType" label="Layout Type">
  <PropDescription>
    Choose between a responsive layout and a fixed layout
  </PropDescription>
  <PropOptions>
    <PropOption value="responsive" label="Responsive" />
    <PropOption value="fixed" label="Fixed" />
  </PropOptions>
</PropBlock>
<PropBlock type="TEXT" name="fixedType" label="Fixed Layout Type">
  <PropDescription>
    Choose the layout used when Layout Type is Fixed
  </PropDescription>
  <PropOptions>
    <PropOption value="grid" label="Grid" />
    <PropOption value="canvas" label="Canvas" />
  </PropOptions>
</PropBlock>
<PropBlock type="INTEGER" name="colNum" label="Number of Columns">
  <PropDescription>
    Number of columns in a fixed grid (default 16)
  </PropDescription>
</PropBlock>
<PropBlock type="INTEGER" name="margin" label="Margin">
  <PropDescription>
    Margin between fixed grid items and the screen (default 10)
  </PropDescription>
</PropBlock>
<PropBlock type="BOOLEAN" name="verticalCompact" label="Vertical Compact">
  <PropDescription>
    Automatically align fixed grid items from top to bottom (default false)
  </PropDescription>
</PropBlock>
<PropBlock type="INTEGER" name="screenWidth" label="Screen Width">
  <PropDescription>
    Width of a fixed layout in pixels (default 1280)
  </PropDescription>
</PropBlock>
<PropBlock type="INTEGER" name="screenHeight" label="Screen Height">
  <PropDescription>
    Height of a fixed layout in pixels (default 720)
  </PropDescription>
</PropBlock>
<PropBlock type="BOOLEAN" name="scale" label="Scaling">
  <PropDescription>
    Scale fixed layout content to the available screen width (default false)
  </PropDescription>
</PropBlock>
<PropBlock type="TEXT" name="imageUrl" label="Image URL" context="url">
  <PropDescription>
    Background image URL for a fixed canvas
  </PropDescription>
</PropBlock>
</PropGroup>
</div>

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

## Layout types

### Responsive

Widgets in the `default` slot are displayed as blocks and adjust to the available screen width. An optional [`oh-masonry`](./oh-masonry.html) component in the `masonry` slot arranges additional content in columns.

### Fixed grid

Widgets are positioned on a fixed grid. Put grid items in the `grid` slot. See [`oh-grid-layout`](./oh-grid-layout.html) for the available grid settings.

### Fixed canvas

Widgets are positioned freely over a fixed-size canvas. Put canvas layers in the `canvas` slot. See [`oh-canvas-layout`](./oh-canvas-layout.html) for details.

## Slots

### `default`

Responsive page content. Contains [`oh-block`](./oh-block.html) components, which organize cards and other widgets.

### `masonry`

Optional responsive masonry content. Contains an [`oh-masonry`](./oh-masonry.html) component.

### `grid`

Items positioned in a fixed grid. Used when `layoutType` is `fixed` and `fixedType` is `grid` (or is omitted).

### `canvas`

Layers containing widgets positioned on a fixed canvas. Used when `layoutType` is `fixed` and `fixedType` is `canvas`.

## Examples

### Responsive page

```yaml
component: oh-layout-page
config:
  label: Responsive page
slots:
  default:
    - component: oh-block
      config: {}
      slots:
        default:
          - component: oh-label-card
            config:
              item: LivingRoom_Temperature
```

### Fixed canvas page

```yaml
component: oh-layout-page
config:
  label: Canvas page
  layoutType: fixed
  fixedType: canvas
  screenWidth: 1280
  screenHeight: 720
slots:
  canvas:
    - component: oh-canvas-layer
      config:
        layerName: Main
      slots:
        default:
          - component: oh-canvas-item
            config:
              x: 20
              y: 20
              w: 240
              h: 120
            slots:
              default:
                - component: oh-label-card
                  config:
                    item: LivingRoom_Temperature
```

<EditPageLink/>
