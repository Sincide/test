// Top bar definition
import Quickshell 1.0

Bar {
    property var screen
    anchorTo(screen, 'top')
    height: 24
    Row {
        Module { source: '../modules/workspaces.qml' }
        Module { source: '../modules/windowtitle.qml' }
        Item { width: 0; Layout.fillWidth: true }
        Module { source: '../modules/net.qml' }
        Module { source: '../modules/audio.qml' }
        Module { source: '../modules/clock.qml' }
    }
}
