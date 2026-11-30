---
id: homie
label: Homie Convention
title: Homie Convention - Bindings
type: binding
description: Devices that follow the [Homie convention](https://homieiot.github.io/) 3.x and 4.x are auto-discovered and represented by this binding and the Homie Thing.
source: https://github.com/openhab/openhab-addons/blob/main/bundles/org.openhab.binding.homie/README.md
logo: "/logos/homie.svg"
install: manual
edit: https://github.com/openhab/openhab-addons/edit/main/bundles/org.openhab.binding.homie/README.md
head:
  - - meta
    - property: og:title
      content: "Homie Convention - Bindings"
  - - meta
    - property: og:description
      content: "Devices that follow the Homie convention 3.x and 4.x are auto-discovered and represented by this binding and the Homie Thing."
---

<!-- Attention authors: Do not edit directly. Please add your changes to the appropriate source repository -->

# Homie Convention Binding

<AddonLogo />

Devices that follow the [Homie convention](https://homieiot.github.io/) 3.x and 4.x are auto-discovered and represented by this binding and the Homie Thing.

The following table shows the topology mapping from Homie to openHAB:

| Homie    | Framework     | Example MQTT topic                 |
|----------|---------------|------------------------------------|
| Device   | Thing         | homie/super-car                    |
| Node     | Channel Group | homie/super-car/engine             |
| Property | Channel       | homie/super-car/engine/temperature |

System trigger channels are supported via non-retained properties with _enum_ data type, using the following formats:

- Format: "PRESSED,RELEASED" -> system.rawbutton
- Format: "SHORT\_PRESSED,DOUBLE\_PRESSED,LONG\_PRESSED" -> system.button
- Format: "DIR1\_PRESSED,DIR1\_RELEASED,DIR2\_PRESSED,DIR2\_RELEASED" -> system.rawrocker


<EditPageLink/>
