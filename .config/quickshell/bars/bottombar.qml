// Bottom bar with system modules
import Quickshell 1.0

Bar {
    property var screen
    anchorTo(screen, 'bottom')
    height: 24
    Row {
        Module { source: '../modules/launcher.qml' }
        Module { source: '../modules/battery.qml' }
        Module { source: '../modules/power.qml' }
        Item { width: 0; Layout.fillWidth: true }
        Module { source: '../modules/systray.qml' }
    }
}
