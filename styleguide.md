---
layout: documentation
title: openhab-docs Markdown StyleGuide
---

# openHAB Documentation Style Guide

## General Remarks

First and foremost we are following the recommendations given at: [https://www.cirosantilli.com/markdown-style-guide/](https://www.cirosantilli.com/markdown-style-guide/).

## Markdown Decisions

An ordered list:

1. Some text
1. Some more text

An unordered list:

- Some text
- Some more text

An unordered loose list (applied if bigger or with nested lists):

- Some text
  - An indented item, making the list "loose"

- Some more text

- And even more text that could also stretch over multiple lines

## VitePress Syntax

The documentation is rendered with [VitePress](https://vitepress.dev/).

Tabs use the [vitepress-plugin-tabs](https://github.com/sapphi-red/vitepress-plugin-tabs) syntax:

```markdown
:::tabs

== DSL

Content of the first tab.

== JS

Content of the second tab.

:::
```

A tabs block is closed by the first `:::`, so don't put other containers such as `::: tip` inside a tab.

Vue interpolates `{{ ... }}` everywhere except in code blocks.
Wrap literal double curly braces in prose or inline code with `<span v-pre>`, e.g. ``<span v-pre>`{{placeholder}}`</span>``.
