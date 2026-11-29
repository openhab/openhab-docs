---
id: inmemory
label: InMemory Persistence
title: InMemory Persistence - Persistence Services
type: persistence
description: The InMemory persistence service provides volatile storage, i.e., it is cleared on shutdown.
install: manual
source: https://github.com/openhab/openhab-addons/blob/main/bundles/org.openhab.persistence.inmemory/README.md
edit: https://github.com/openhab/openhab-addons/edit/main/bundles/org.openhab.persistence.inmemory/README.md
head:
  - - meta
    - property: og:title
      content: "InMemory Persistence - Persistence Services"
  - - meta
    - property: og:description
      content: "The InMemory persistence service provides volatile storage, i.e., it is cleared on shutdown."
---

<!-- Attention authors: Do not edit directly. Please add your changes to the appropriate source repository -->

# InMemory Persistence

The InMemory persistence service provides volatile storage, i.e., it is cleared on shutdown.
Because of that, the `restoreOnStartup` strategy is not supported for this service.

The main use case is to store data that is needed during runtime, e.g., temporary storage of forecast data that is retrieved from a binding.

The default strategy for this service is `forecast`.
Unlike other persistence services, you MUST add a configuration, otherwise no data will be persisted.
To avoid excessive memory usage, it is recommended to persist only a limited number of items and use a strategy that stores only data that is actually needed.

The service has a global configuration option `maxEntries` to limit the number of data points per item; the default value is `512`.
When the number of data points is reached and a new value is persisted, the oldest (by timestamp) value will be removed.
A `maxEntries` value of `0` disables automatic purging.


<EditPageLink/>
