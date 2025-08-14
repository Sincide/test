// Clock with date popup placeholder
import Quickshell 1.0
Item {
    width: txt.paintedWidth
    Timer { interval: 60000; running: true; repeat: true; onTriggered: txt.text = new Date().toLocaleTimeString() }
    Text { id: txt; text: new Date().toLocaleTimeString() }
}
