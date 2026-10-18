pragma Singleton
import Quickshell
import Quickshell.Services.Notifications
import QtQuick

Singleton {
    NotificationServer {
        persistenceSupported: true
        actionIconsSupported: true
        onNotification: notif => {
            console.log("We received a notification!");
        }
    }
}
