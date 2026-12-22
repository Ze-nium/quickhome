pragma Singleton
import Quickshell
import Quickshell.Services.Notifications
import QtQuick

Singleton {
    id: notifSingleton
    // property string notifTitle: "Empty"
    // property string notifTxtBody: "Empty"
    // property Notification notifObject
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
        // NotificationCenter.notifTitle = incomingNotif.appName;
        // NotificationCenter.notifTxtBody = incomingNotif.body;
        // NotificationCenter.notifReceived = true;
        // NotificationCenter.notifObject = incomingNotif;
        }
    }
}
