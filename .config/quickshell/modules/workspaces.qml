// Display workspace information
import Quickshell 1.0

Item {
    width: content.width
    Text {
        id: content
        text: Exec.json('../scripts/wm-workspaces.sh').current
    }
}
