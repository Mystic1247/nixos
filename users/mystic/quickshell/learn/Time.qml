// A singleton: one shared object, so all bars read the same clock.

pragma Singleton

import Quickshell
import QtQuick

Singleton {
    readonly property string text: Qt.formatDateTime(clock.date, "ddd d MMM  hh:mm:ss")

    SystemClock {
        id: clock
        precision: SystemClock.Seconds
    }
}
