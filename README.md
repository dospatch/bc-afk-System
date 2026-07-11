# bc-afk-System

# BC-AFK System

## Overview

BC-AFK is a professional Anti-AFK system created for FiveM roleplay servers. It is designed to automatically detect inactive players, notify them with a modern interface, and remove inactive connections when the configured timeout is reached.

The goal of BC-AFK is to help server owners maintain server performance, prevent unused player slots, and provide staff members with better control over inactive users.

---

# Features

## Advanced AFK Detection

BC-AFK monitors multiple player activities including:

* Keyboard movement
* Mouse movement
* Camera movement
* Controller input
* Player activity state

The system automatically resets the AFK timer when activity is detected.

---

## Modern Warning System

Players receive a professional warning interface before being removed.

The warning system includes:

* Countdown timer
* Visual notifications
* Customizable messages
* NUI-based interface

Players can simply return to activity to cancel the warning.

---

## Staff Tools

BC-AFK includes staff management features:

* Staff bypass permissions
* AFK player monitoring
* Manual AFK controls
* Administrative commands

Staff members can remain connected without being removed by the system.

---

## Framework Support

BC-AFK supports:

* Standalone FiveM servers
* QB-Core
* ESX
* Qbox

Framework detection can be configured automatically or manually.

---

## Discord Logging

Server owners can enable Discord webhook logging for:

* AFK warnings
* Player kicks
* Staff bypass actions
* System events

Logs provide useful information for server management and moderation.

---

# Installation

1. Place the resource inside your FiveM resources folder.

Example:

```
resources/[bc]/bc-afk
```

2. Add the following to your server.cfg:

```
ensure bc-afk
```

3. Configure:

```
config.lua
```

4. Restart your server.

---

# Configuration

BC-AFK includes a simple configuration system for:

* Warning timers
* Kick timers
* Framework selection
* Discord logs
* Permissions
* Detection settings
* Messages

---

# Commands

## Players

```
/afk
```

Displays your current AFK timer.

```
/afktime
```

Displays your remaining time before kick.

---

## Staff

```
/afkstatus
```

Shows players currently marked as AFK.

```
/kickafk
```

Kicks all detected AFK players.

```
/toggleafk
```

Turns the AFK system on or off.

---

# Support

For support, updates, and future releases, contact the BC Gaming development team.

Thank you for choosing BC-AFK.
