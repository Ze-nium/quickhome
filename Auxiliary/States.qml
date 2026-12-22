pragma Singleton

import Quickshell.Services.Notifications
import Quickshell

// Singleton for the Dashboard, as Qt does not have closures to expose Dashboard's children to Bar
Singleton {
    property string shown: "hidden"

    // // For volume
    // property real vol: 0
    // property bool isMuted: false

    // States and configuration for notification related code
    property int notifExpiry: 5
    property Notification currentNotif
    signal updateExpiryTime
}
