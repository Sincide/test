// Main QML entry spawning bars per monitor
import Quickshell 1.0

Shell {
    id: root
    Component.onCompleted: console.log('Quickshell started')

    // Iterate screens
    for (let s of Screen.screens) {
        // Top bar instance
        loadComponent("bars/topbar.qml", {screen: s});
        // Bottom bar instance
        loadComponent("bars/bottombar.qml", {screen: s});
    }

    // Global panels
    loadComponent("panels/configpanel.qml")
    loadComponent("panels/notifpanel.qml")
}
