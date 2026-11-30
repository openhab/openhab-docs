---
id: bluetooth.bluegiga
label: Bluetooth BlueGiga Adapter
title: Bluetooth BlueGiga Adapter - Bindings
type: binding
description: This extension supports Bluetooth access via a BlueGiga (BLED112) USB dongle.
source: https://github.com/openhab/openhab-addons/blob/main/bundles/org.openhab.binding.bluetooth.bluegiga/README.md
prev: "../bluetooth/"
logo: "/logos/bluetooth.bluegiga.png"
install: manual
edit: https://github.com/openhab/openhab-addons/edit/main/bundles/org.openhab.binding.bluetooth.bluegiga/README.md
head:
  - - meta
    - property: og:title
      content: "Bluetooth BlueGiga Adapter - Bindings"
  - - meta
    - property: og:description
      content: "This extension supports Bluetooth access via a BlueGiga (BLED112) USB dongle."
---

<!-- Attention authors: Do not edit directly. Please add your changes to the appropriate source repository -->

# Bluetooth BlueGiga Adapter

<AddonLogo />

This extension supports Bluetooth access via a BlueGiga (BLED112) USB dongle.

## Supported Things

It defines the following bridge type:

| Bridge Type ID | Description                                                               |
|----------------|---------------------------------------------------------------------------|
| bluegiga       | A BlueGiga USB dongle using a BLED112 chip                                |

## Discovery

The adapter cannot be discovered; its serial port must be manually configured.

## Bridge Configuration

The bluegiga bridge requires the configuration parameter `port`, which corresponds to the serial port the dongle is connected to.
Additionally, the parameter `backgroundDiscovery` can be set to true/false. When set to true, any Bluetooth device of which broadcasts are received is added to the Inbox.

## Example

This is how a BlueGiga adapter can be configured textually in a *.things file:

```java
Bridge bluetooth:bluegiga:1 [ port="/dev/ttyS0", backgroundDiscovery=false ]
```


<EditPageLink/>
