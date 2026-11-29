---
title: oh-chart-tooltip - Tooltip
component: oh-chart-tooltip
label: Tooltip
description: Reference documentation for the oh-chart-tooltip component
source: https://github.com/openhab/openhab-webui/edit/main/bundles/org.openhab.ui/doc/components/oh-chart-tooltip.md
prev: /docs/ui/components/
head:
  - - meta
    - property: og:title
      content: "oh-chart-tooltip - Tooltip"
  - - meta
    - property: og:description
      content: "Reference documentation for the oh-chart-tooltip component"
---

# oh-chart-tooltip - Tooltip

<!-- Put a screenshot here if relevant:
![](./images/oh-chart-tooltip/header.jpg)
-->

[[toc]]

<!-- Note: you can overwrite the definition-provided description and add your own intro/additional sections instead -->
<!-- DO NOT REMOVE the following comments if you intend to keep the definition-provided description -->
<!-- GENERATED componentDescription -->

<!-- GENERATED /componentDescription -->

## Configuration

<!-- DO NOT REMOVE the following comments -->
<!-- GENERATED props -->
### General
<div class="props">
<PropGroup label="General">
<PropBlock type="BOOLEAN" name="show" label="Show">
  <PropDescription>
    Whether to show or not this component
  </PropDescription>
</PropBlock>
<PropBlock type="TEXT" name="orient" label="Orientation">
  <PropOptions>
    <PropOption value="horizontal" label="Horizontal" />
    <PropOption value="vertical" label="Vertical" />
  </PropOptions>
</PropBlock>
<PropBlock type="BOOLEAN" name="confine" label="Confine">
  <PropDescription>
    Keep the tooltip within the chart bounds
  </PropDescription>
</PropBlock>
<PropBlock type="BOOLEAN" name="smartFormatter" label="Smart Formatter">
  <PropDescription>
    Automatically format numbers according to local configuration (e.g., decimal places) & Display markArea information
  </PropDescription>
</PropBlock>
</PropGroup>
</div>


<!-- GENERATED /props -->

<!-- If applicable describe how properties are forwarded to a underlying component from Framework7, ECharts, etc.:
### Inherited Properties

-->

<!-- If applicable describe the slots recognized by the component and what they represent:
### Slots

#### `default`

The contents of the oh-chart-tooltip.

-->

<!-- Add as many examples as desired - put the YAML in a details container when it becomes too long (~150/200+ lines):
## Examples

### Example 1

![](./images/oh-chart-tooltip/example1.jpg)

```yaml
component: oh-chart-tooltip
config:
  prop1: value1
  prop2: value2
```

### Example 2

![](./images/oh-chart-tooltip/example2.jpg)

::: details YAML
```yaml
component: oh-chart-tooltip
config:
  prop1: value1
  prop2: value2
slots
```
:::

-->

<!-- Try to clean up URLs to the forum (https://community.openhab.org/t/<threadID>[/<postID>] should suffice)
## Community Resources

- [Community Post 1](https://community.openhab.org/t/12345)
- [Community Post 2](https://community.openhab.org/t/23456)
-->

<EditPageLink/>
