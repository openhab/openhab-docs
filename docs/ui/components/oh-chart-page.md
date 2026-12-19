---
title: oh-chart-page - Chart Page
component: oh-chart-page
label: Chart Page
description: Visualize historical series
source: https://github.com/openhab/openhab-webui/edit/main/bundles/org.openhab.ui/doc/components/oh-chart-page.md
prev: /docs/ui/components/
head:
  - - meta
    - property: og:title
      content: "oh-chart-page - Chart Page"
  - - meta
    - property: og:description
      content: "Visualize historical series"
---

# oh-chart-page - Chart Page

<!-- Put a screenshot here if relevant:
![](./images/oh-chart-page/header.jpg)
-->

[[toc]]

<!-- Note: you can overwrite the definition-provided description and add your own intro/additional sections instead -->
<!-- DO NOT REMOVE the following comments if you intend to keep the definition-provided description -->
<!-- GENERATED componentDescription -->
Visualize historical series
<!-- GENERATED /componentDescription -->

## Configuration

<!-- DO NOT REMOVE the following comments -->
<!-- GENERATED props -->
### General
<div class="props">
<PropGroup label="General">
<PropBlock type="TEXT" name="chartType" label="Chart Type" required="true">
  <PropDescription>
    Define a fixed period for the chart, aligned at the beginning of the period, e.g. January 1st at midnight for a year chart. If not set (or set to dynamic), the length of the period will be configurable but certain combinations like aggregated series might not work
  </PropDescription>
  <PropOptions>
    <PropOption value="(empty)" label="Dynamic period" />
    <PropOption value="day" label="Day" />
    <PropOption value="isoWeek" label="Week (always starting on Monday)" />
    <PropOption value="week" label="Week (starts according to locale)" />
    <PropOption value="month" label="Month" />
    <PropOption value="year" label="Year" />
    <PropOption value="twoYears" label="2 Years" />
    <PropOption value="threeYears" label="3 Years" />
    <PropOption value="fiveYears" label="5 Years" />
  </PropOptions>
</PropBlock>
<PropBlock type="TEXT" name="period" label="Initial Period">
  <PropDescription>
    The initial period for the chart
  </PropDescription>
  <PropOptions>
    <PropOption value="h" label="h" />
    <PropOption value="2h" label="2h" />
    <PropOption value="4h" label="4h" />
    <PropOption value="12h" label="12h" />
    <PropOption value="D" label="D" />
    <PropOption value="2D" label="2D" />
    <PropOption value="3D" label="3D" />
    <PropOption value="W" label="W" />
    <PropOption value="2W" label="2W" />
    <PropOption value="M" label="M" />
    <PropOption value="2M" label="2M" />
    <PropOption value="4M" label="4M" />
    <PropOption value="6M" label="6M" />
    <PropOption value="Y" label="Y" />
    <PropOption value="2Y" label="2Y" />
    <PropOption value="3Y" label="3Y" />
    <PropOption value="5Y" label="5Y" />
    <PropOption value="10Y" label="10Y" />
  </PropOptions>
</PropBlock>
<PropBlock type="INTEGER" name="initialWeek" label="Initial Week" context="week">
  <PropDescription>
    The initial week of the year for the chart.
  </PropDescription>
</PropBlock>
<PropBlock type="TEXT" name="initialMonth" label="Initial Month" context="month">
  <PropDescription>
    The initial month of the year for the chart.
  </PropDescription>
</PropBlock>
<PropBlock type="INTEGER" name="initialYear" label="Initial Year">
  <PropDescription>
    The initial year for the chart.
  </PropDescription>
</PropBlock>
<PropBlock type="DECIMAL" name="future" label="Future Proportion">
  <PropDescription>
    The proportion of the period that should extend into the future
  </PropDescription>
  <PropOptions>
    <PropOption value="0" label="0% - Past only" />
    <PropOption value="0.25" label="25% - 3/4 past, 1/4 future" />
    <PropOption value="0.5" label="50% - 1/2 past, 1/2 future" />
    <PropOption value="0.75" label="75% - 1/4 past, 3/4 future" />
    <PropOption value="1" label="100% - Future only" />
  </PropOptions>
</PropBlock>
<PropBlock type="INTEGER" name="formatterMaxDecimalPlaces" label="Max Decimal Places">
  <PropDescription>
    The maximum number of decimal places to show for values.
  </PropDescription>
</PropBlock>
<PropBlock type="BOOLEAN" name="periodVisible" label="Period Visible">
  <PropDescription>
    Whether the period selector should be visible
  </PropDescription>
</PropBlock>
<PropBlock type="TEXT" name="height" label="Height">
  <PropDescription>
    The height of the chart in pixels or CSS units.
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

The contents of the oh-chart-page.

-->

<!-- Add as many examples as desired - put the YAML in a details container when it becomes too long (~150/200+ lines):
## Examples

### Example 1

![](./images/oh-chart-page/example1.jpg)

```yaml
component: oh-chart-page
config:
  prop1: value1
  prop2: value2
```

### Example 2

![](./images/oh-chart-page/example2.jpg)

::: details YAML
```yaml
component: oh-chart-page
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
