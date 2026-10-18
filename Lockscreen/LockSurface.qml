pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Controls
import Quickshell
import Quickshell.Wayland
import Quickshell.Io
import Quickshell.Widgets
import qs.Lockscreen
import qs.Auxiliary

WlSessionLock {
    id: lock

    WlSessionLockSurface {
        LockUI {}
    }
}
