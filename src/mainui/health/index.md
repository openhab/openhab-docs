---
title: Health
---

# Health

<!-- START MAINUI SIDEBAR DOC - DO NOT REMOVE -->
The **Health** menu shows potential issues with your openHAB setup, so you can fix them before they cause problems.
It is only available to administrators.

The overview lists the available checks.
A red badge shows the number of issues a check has found.

- [**Thing Status**](things)<br>
  Things that are not online, and Things that have gone offline from time to time.
  See [Thing Status](/mainui/health/things.html) for details.
- **Orphan Links**<br>
  Links between Items and Thing Channels where the Item or the Channel does not exist.
  Links of managed Items can be purged here; links defined in `.items` files must be fixed in the corresponding file.
- **Semantic Model Conflicts**<br>
  Items whose semantic configuration is ambiguous:
  a Point only belongs to one Equipment or Location, an Equipment only belongs to one Equipment or Location, and a Location only belongs to one Location.
  Only managed Items can be changed in the UI; file-based configurations must be fixed in the corresponding file.
- **Persistence Problems**<br>
  Persistence configurations without Items to persist or without strategies, a missing default persistence service, or a persistence service that is configured both in the UI and in a `.persist` file.
<!-- END MAINUI SIDEBAR DOC - DO NOT REMOVE -->

![Health overview](../images/health-overview.png)
