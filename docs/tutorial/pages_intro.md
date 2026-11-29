---
title: Pages - Introduction
source: https://github.com/openhab/openhab-docs/blob/main/src/tutorial/pages_intro.md
edit: https://github.com/openhab/openhab-docs/edit/main/src/tutorial/pages_intro.md
head:
  - - meta
    - property: og:title
      content: "Pages - Introduction"
  - - meta
    - property: og:description
      content: "a vendor and technology agnostic open source automation software for your home"
---

# Introduction to Pages

openHAB 3 introduced a new unified user interface called Main UI.
Almost everything that can be configured in openHAB can be configured through Main UI.

In addition to being used for the administration of openHAB, Main UI can serve as the interface presented to the users of your home automation system.
You can find an example of the Main UI on the [demo page](https://demo.openhab.org/#!/).

[[toc]]

## Role Based Access

Main UI presents two different views to users depending on the type of user they log in as.
The two types of users are regular users and administrators.

### Regular Users

Regular users are those who have either not logged in or who have not been configured to be administrators.
These users can see all of the interactive parts of the UI (i.e. Pages) and can open other apps (icon at the upper right hand corner of the screen), but they cannot see any of the administration interfaces nor can they access the administration functions through the REST API.

![regular user view](./images/regular_user.png)

Notice that none of the administration menus are shown, only the user Pages defined to interact with your home automation.

The sidebar menu can be hidden by clicking the push pin icon right above the openHAB logo.

By default, these menus can be accessed by anyone on your network whether or not they are logged in.

### Administration Users

You will recall that back in "First Steps" the first thing you did was create an administration user.
These users have full access to all parts of openHAB.
Their list of available menu options includes Settings, Developer Tools, and the Developer Sidebar.
These are most of the parts of openHAB that you have been interacting with thus far.

![admin user view](./images/admin_user.png)

Notice the new Settings and Developer Tools menus are accessible to administrators.

## Pages and Other User Interfaces

Every openHAB deployment is unique.
Consequently, every administrator of an openHAB instance will need to create a custom interface for the users of their bespoke home automation system.
openHAB provides a number of options to support this in addition to Main UI Pages.

| Interface                                      | Purpose                                                                                                                                                                     | How the UI is Defined                                                                                                                                                                                                                                                                                                                  | Notes                                           |
|------------------------------------------------|-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------|----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|-------------------------------------------------|
| [Pages](/docs/ui/index.html)                | Built into Main UI. Allows for a rich set of options to present your home automation.                                                                                       | Can be built automatically through the semantic model as well as customized which includes [Layout Pages](/docs/ui/layout-pages.html), [Map Pages](/docs/ui/map-pages.html), [Floorplan Pages](/docs/ui/floorplan-pages.html), [Tabbed Pages](/docs/ui/tabbed-pages.html) and [Chart Pages](/docs/ui/chart-pages.html). |                                                 |
| [Sitemaps](/docs/ui/sitemaps.html)          | A simple declaritive way to define a simple user interface                                                                                                                  | Created using .sitemap files or through Main UI.                                                                                                                                                                                                                                                                                       | Used by Basic UI and the phone apps by default. |
| [HABPanel](/docs/ui/habpanel/habpanel.html) | UI designed for fixed wall mounted tablets and similar touch screen displays using a blocks interface (e.g. the Windows 10 start menu) with a lot of customization options. | Built graphically though the browser. A number of custom widgets are defined and installable.                                                                                                                                                                                                                                          |                                                 |
| [HABot](/docs/ui/habot/)                    | Provides a basic chatbot interface to interact with your home automation through natural langauge.                                                                          | Requires the configuration of the semantic model.                                                                                                                                                                                                                                                                                      |                                                 |

Once installed, any non-Pages UI can be accessed in the "Other Apps" menu that pops up when clicking on the square icon in the upper right corner of the Main UI Overview page (the first page you see when first accessing openHAB).

![other apps menu](./images/other_apps.png)

In addition, HABot will add a text box to the top of your Pages where one can start a conversation with openHAB.

![HABot text entry](./images/habot_text.png)

The rest of this tutorial will focus on Pages.

<EditPageLink/>
