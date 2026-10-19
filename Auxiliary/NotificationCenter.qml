pragma Singleton
import Quickshell
import Quickshell.Services.Notifications
import QtQuick

Singleton {
    property string notifTitle: "Empty"
    property string notifTxtBody: "Empty"
    property Notification notifObject
    NotificationServer {
        id: notifServer
        persistenceSupported: true
        onNotification: incomingNotif => {
            console.log("We received a notification!");
            NotificationCenter.notifTitle = incomingNotif.appName;
            NotificationCenter.notifTxtBody = incomingNotif.body;
            incomingNotif.tracked = true;
            NotificationCenter.notifObject = incomingNotif;
        }
    }
}
