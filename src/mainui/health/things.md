---
title: Health - Thing Status
---

# Health - Thing Status

<!-- START MAINUI SIDEBAR DOC - DO NOT REMOVE -->
**Thing Status** keeps a history of the status changes of all Things, so you can find devices that go offline from time to time without searching the event log or writing rules.
The history is kept across restarts of openHAB.

The page has three tabs:

- **Not online**: Things whose status is currently not `ONLINE`, the longest-lasting first.
  Disabled Things are listed separately below them.
- **Unstable**: Things that have gone offline since their outages were last dismissed, with the number of outages, the average uptime and when the last outage happened and how long it lasted.
- **Silenced**: Things that you have silenced.

Use the search bar to filter the lists by label or UID.
Check **Group by bridge** to group the Things by their Bridge.
Each group shows the Bridge with its status and UID, so problems caused by a Bridge are easy to spot.

## Dismiss and Silence

- **Dismiss** acknowledges the outages of a Thing up to now.
  The Thing leaves the Unstable list and is listed again on its next outage.
- **Silence** hides a Thing that is known to misbehave from the lists and from the issue count on the Health overview, until you unsilence it.
  The Thing is still tracked.
  Silencing a Bridge also hides the problems its Things report because of the Bridge.

Swipe a Thing to the left to dismiss or silence it.
To dismiss or silence several Things at once, click **Select**, select the Things and use the buttons in the bottom toolbar.

## Status History of a Thing

Click a Thing to see its status history.
You can also open it from the Thing's page in **Settings → Things** with the <!--F7 waveform_path_ecg --> status history icon in the upper right corner.

- **Timeline**: the statuses of the Thing (green when online) and its outages (red when caused by the Thing, orange when caused by its Bridge) over time.
  Use the buttons to show the last hour, day, week etc., or zoom with the mouse wheel and the slider.
  Maintenance windows are shaded.
  Hover over a bar to see the details.
- **Statistics**: the number of outages caused by the Thing and by its Bridge, the availability, the average uptime and outage duration and the longest outage, for the retention period.
  The totals since tracking started are kept even when older status changes are removed.
- **Dismiss** and **Silence** buttons.
- **Outages**: when each outage started and ended, with the status detail and description that caused it.
- **Status changes**: all recorded status changes with their status detail and description.
  A change of only the description, e.g. a binding counting its reconnection attempts, is not a status change of its own: the first description, which usually tells the cause, is kept together with the latest one and how often it changed.
  Descriptions are stored in the language of the server.
  Changes that happen within two seconds of each other are shown with milliseconds.
  **Duration** is the time the Thing spent in the new status.

## How Outages Are Counted

An outage starts when a Thing leaves the `ONLINE` status, and ends when it is `ONLINE` again.

- If the Thing went offline because of its Bridge (`BRIDGE_OFFLINE` or `BRIDGE_UNINITIALIZED`), the outage is caused by the Bridge, otherwise by the Thing itself.
- Disabling, removing or re-initializing a Thing, e.g. after a configuration change, is not an outage.
- Time in which openHAB was not running counts neither as uptime nor as outage.

## Maintenance Windows

Click **Maintenance windows** to define periods in which status changes are expected, e.g. because of an upstream service window or a nightly router reboot.
They apply to all Things:

- An outage that starts in a maintenance window and ends within it is not counted.
- If a Thing is still not online when the window ends, the outage is counted from the end of the window.

A maintenance window happens either **once**, from a start to an end time, or is **recurring**: it then starts at the given time on the selected days (every day if no day is selected) and lasts for the given number of minutes, at most one day.
The time of a recurring window is in the time zone of the openHAB server.

Maintenance windows also apply to the status history that is already recorded, so you can add a window for a past outage of your internet provider.
The totals since tracking started only skip outages that start in a maintenance window.

## Configuration

The status history is configured in **Settings → System Services → Thing Status History**:

- **Retention Period**: the number of days status changes are kept (default 30).
- **Maximum Changes per Thing**: the maximum number of status changes kept for each Thing (default 100); the oldest changes are removed first, but the start of an outage is kept as long as later changes within it are kept.
<!-- END MAINUI SIDEBAR DOC - DO NOT REMOVE -->

![Thing Status, unstable Things grouped by Bridge](../images/health-thing-status.png)

![Status history of a Thing: timeline and statistics](../images/health-thing-status-details.png)

![Outages and status changes of a Thing](../images/health-thing-status-changes.png)

![Editing a maintenance window](../images/health-maintenance-windows.png)

## REST API

The status history is also available through the REST API for administrators, e.g. for monitoring:

| Endpoint                                          | Description                                                           |
|---------------------------------------------------|-----------------------------------------------------------------------|
| `GET /rest/things/health`                         | Statistics of all Things and the number of Things that need attention |
| `GET /rest/things/health/{thingUID}`              | Statistics, outages and status changes of a Thing                     |
| `POST /rest/things/health/{thingUID}/dismiss`     | Dismiss the outages of a Thing up to now                              |
| `PUT /rest/things/health/{thingUID}/silenced`     | Silence (`true`) or unsilence (`false`) a Thing                       |
| `GET/POST /rest/things/health/maintenance`        | List or add maintenance windows                                       |
| `PUT/DELETE /rest/things/health/maintenance/{id}` | Change or remove a maintenance window                                 |
