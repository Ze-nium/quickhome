pragma Singleton
import Quickshell
import Quickshell.Services.Notifications
import QtQuick

Singleton {
    id: notifSingleton
    signal notifReceived(notifTitle: string, notifTxtBody: string, notifObject: Notification, notifSummary: string)
    NotificationServer {
        id: notifServer
        // Enabling flags for invoking clients
        persistenceSupported: true
        bodySupported: true
        bodyMarkupSupported: true
        actionsSupported: true
        imageSupported: true
        actionIconsSupported: true

        onNotification: incomingNotif => {
            // console.log("We received a notification!");
            incomingNotif.tracked = true;
            notifSingleton.notifReceived(incomingNotif.appName, incomingNotif.body, incomingNotif, incomingNotif.summary);
        }
    }
}
