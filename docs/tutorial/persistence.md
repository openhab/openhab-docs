---
title:  Persistence
source: https://github.com/openhab/openhab-docs/blob/main/src/tutorial/persistence.md
edit: https://github.com/openhab/openhab-docs/edit/main/src/tutorial/persistence.md
head:
  - - meta
    - property: og:title
      content: "Persistence"
  - - meta
    - property: og:description
      content: "a vendor and technology agnostic open source automation software for your home"
---

# Persistence

There are many times in home automation where one wants to keep, chart, and otherwise use the historic states of their Items.
openHAB has the concept of Persistence to achieve this.
With Persistence one can:

- Chart a temperature sensor's reading over time (more on this later)
- Restore an Item to the state it had prior to openHAB closing down or restarting
- Use the state of an Item in the past, or some aggregate of the state of an Item in the past (e.g. average since one hour ago) in automation rules (more on this later).

There are many different databases, some embedded and others running as an external service that are supported for Persistence.
Those that are not embedded require the installation and configuration of a separate database server.

Note that Persistence only saves Item states.

[[toc]]

## Persistence Concepts

As previously mentioned, Persistence saves Item states.
But the question is, when does it save those Item states?

- Every time the Item changes?
- Every time the Item is updated (an update does not necessarily result in the Item changing state)?
- Only when the Item receives a command?
- Every minute whether it has received an event or not?

These are all different _persistence strategies_.
openHAB supports all of them, and they can be combined (e.g. every Item changed and every five minutes.)

One special persistence strategy is `restoreOnStartup` which will update the Item with the most recently saved Item state when openHAB starts up or otherwise refreshes the Item.

The good news here is that if you don't know what you may want to use persistence for, you can just keep the defaults and move to the next step.

## Persistence Configuration

Each persistence add-on comes with it's own suggested persistence strategy.
See the documentation for the specific persistence add-on for what the suggested strategy is.
The suggested strategy will not be applied automatically, but will be suggested when configuring through the UI.
See the [Persistence docs](/docs/configuration/persistence.html) for full documentation, and see the installation page for the method you used to install openHAB for a table listing file locations.
If you wish to configure persistence through configuration files, at a high level, you will create a file in `$OH_CONF/persistence` with the name of the add-on and a .persist extension (e.g. `influxdb.persist`).
Edit the file per the docs to define the strategies.

Often, one will not want to use the same persistence strategy for all Items.
One may not even want to save all their Items, or may want to save different Items to different databases using different strategies.
For example, a common approach would be to use [`MapDB`](/addons/persistence/mapdb/) only for those Items that should be restored on startup, [`rrd4j`](/addons/persistence/rrd4j) with an `everyChange` and `everyMinute` strategy for number and binary (Switch, Contact) type Items that are to be charted, and [`Influxdb`](/addons/persistence/influxdb) with an `everyUpdate` strategy for analysis with external tools.

## Recommended Persistence Configuration

openHAB has a [rrd4j](/addons/persistence/rrd4j) persistence addon that comes with a suggested persistence strategy of `everyChange`, `everyMinute`, and `restoreOnStartup` for every supported Item.
Configuring and using this will allow analyzing many items' history out-of-the-box.
The good thing about `rrd4j` is that the database never grows beyond a given size, so you never have to clean it up.
However, the way it achieves this (replacing ten readings with the average of the ten readings as the data gets older) makes the database not work for all Item types.
If you need to `restoreOnStartup` unsupported Item types, [MapDB](/addons/persistence/mapdb/) might be a better choice for these items.

## Why Bother with Persistence?

The reason one would set up both the Model discussed in the previous tutorial and Persistence is that it will make creating your user interfaces much easier and much more rich.
For example, a set of UI pages will be created automatically in Main UI based on the model.
And just about anyplace you can interact with an Item in Main UI, there will be an "Analyze" button that will generate a chart based on the data saved in persistence.

<EditPageLink/>
