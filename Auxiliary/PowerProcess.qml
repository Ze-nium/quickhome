pragma Singleton
import Quickshell
import QtQuick
import Quickshell.Io

Singleton {
    id: root

    Process {
        id: powerProc
    }

    function exec(cmd) {
        powerProc.command = cmd
        powerProc.startDetached()
    }

    function shutdown() { exec(["systemctl", "poweroff"]); }
    function reboot()   { exec(["systemctl", "reboot"]); }
    function sleep()  { exec(["systemctl", "sleep"]); }
    function logout()   { exec(["hyprctl", "dispatch", "exit"]); }
}
