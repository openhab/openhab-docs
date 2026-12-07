---
title: oh-home-page - Home Page
component: oh-home-page
label: Home page
description: The root component for the openHAB home page
source: https://github.com/openhab/openhab-webui/edit/main/bundles/org.openhab.ui/doc/components/oh-home-page.md
prev: /docs/ui/components/
head:
  - - meta
    - property: og:title
      content: "oh-home-page - Home Page"
  - - meta
    - property: og:description
      content: "The root component for the openHAB home page"
---

# oh-home-page - Home Page

[[toc]]

<!-- DO NOT REMOVE the following comments -->
<!-- GENERATED componentDescription -->
The root component for the openHAB home page
<!-- GENERATED /componentDescription -->

`oh-home-page` configures the built-in Home page. It provides the Overview tab and the model tabs for Locations, Equipment, and Properties. Unlike a layout page, the page content is primarily generated from the semantic model; its slots customize the model tabs and their cards.

## Configuration

The home page editor exposes these settings under the page configuration. The navbar and background defaults apply separately to mobile and desktop. A user's explicit Home page appearance preference takes precedence over these defaults.

<!-- DO NOT REMOVE the following comments -->
<!-- GENERATED props -->
### General
<div class="props">
<PropGroup label="General">
<PropBlock type="BOOLEAN" name="hideNavbar" label="Hide Navigation bar">
  <PropDescription>
    Hide navigation bar on top when page is displayed (You can additionally hide the sidebar using its pin icon) (default false)
  </PropDescription>
</PropBlock>
<PropBlock type="BOOLEAN" name="simpleNavbarMobileDefault" label="Default to Simple Navbar on Mobile">
  <PropDescription>
    Use the simple navbar by default on mobile devices
  </PropDescription>
</PropBlock>
<PropBlock type="BOOLEAN" name="simpleNavbarDesktopDefault" label="Default to Simple Navbar on Desktop">
  <PropDescription>
    Use the simple navbar by default on desktop devices
  </PropDescription>
</PropBlock>
<PropBlock type="BOOLEAN" name="standardBackgroundMobileDefault" label="Default to Standard Background on Mobile">
  <PropDescription>
    Use the standard background (light grey in light mode) by default on mobile devices
  </PropDescription>
</PropBlock>
<PropBlock type="BOOLEAN" name="standardBackgroundDesktopDefault" label="Default to Standard Background on Desktop">
  <PropDescription>
    Use the standard background (light grey in light mode) by default on desktop devices
  </PropDescription>
</PropBlock>
<PropBlock type="TEXT" name="displayModelCardsTo" label="Display model cards to">
  <PropDescription>
    Restrict who sees the Locations/Equipment/Properties tabs with the model cards
  </PropDescription>
  <PropOptions multiple="true">
    <PropOption value="role:administrator" label="Administrators" />
    <PropOption value="role:user" label="Users" />
  </PropOptions>
</PropBlock>
<PropBlock type="TEXT" name="allowChatInputTo" label="Allow chat input box to">
  <PropDescription>
    Restrict who can interact with the chatbot input box on the top of the Overview tab (when available)
  </PropDescription>
  <PropOptions multiple="true">
    <PropOption value="role:administrator" label="Administrators" />
    <PropOption value="role:user" label="Users" />
  </PropOptions>
</PropBlock>
<PropBlock type="TEXT" name="hiddenModelTabs" label="Hidden Model Tabs">
  <PropDescription>
    Hide individual model exploring tabs from view
  </PropDescription>
  <PropOptions multiple="true">
    <PropOption value="locations" label="Locations" />
    <PropOption value="equipment" label="Equipment" />
    <PropOption value="properties" label="Properties" />
  </PropOptions>
</PropBlock>
</PropGroup>
</div>


<!-- GENERATED /props -->

## Slots

The page has three model-tab slots:

- `locations` contains an `oh-locations-tab`.
- `equipment` contains an `oh-equipment-tab`.
- `properties` contains an `oh-properties-tab`.

The home-page editor creates these tab components by default. Each tab's configuration controls how its model cards are displayed. Card-specific overrides are stored in the tab component's slots and can be edited in the design or YAML editor. When no override is configured for a model card, the UI uses the corresponding default card component.

The Overview tab is built into the Home page and is not supplied through a slot. Its chat input can be restricted with `allowChatInputTo`.

## Implementation

- [`home.vue`](https://github.com/openhab/openhab-webui/blob/main/bundles/org.openhab.ui/web/src/pages/home.vue) renders the Home page, applies the appearance defaults, and controls model-tab visibility.
- [`home-edit.vue`](https://github.com/openhab/openhab-webui/blob/main/bundles/org.openhab.ui/web/src/pages/settings/pages/home/home-edit.vue) provides the visual/YAML editor and initializes the three model-tab slots.
- [`model-tab.vue`](https://github.com/openhab/openhab-webui/blob/main/bundles/org.openhab.ui/web/src/pages/home/model-tab.vue) renders cards for the selected semantic-model tab.
- [`widgets/home/index.ts`](https://github.com/openhab/openhab-webui/blob/main/bundles/org.openhab.ui/web/src/assets/definitions/widgets/home/index.ts) defines the page and tab/card configuration parameters.

## Example

This is the default page structure created by the Home page editor:

```yaml
component: oh-home-page
config:
  label: Home Page
slots:
  locations:
    - component: oh-locations-tab
      config: {}
      slots: {}
  equipment:
    - component: oh-equipment-tab
      config: {}
      slots: {}
  properties:
    - component: oh-properties-tab
      config: {}
      slots: {}
```

For example, hide the Properties tab and restrict the model tabs to administrators:

```yaml
component: oh-home-page
config:
  hiddenModelTabs:
    - properties
  displayModelCardsTo:
    - role:administrator
```

<EditPageLink/>
