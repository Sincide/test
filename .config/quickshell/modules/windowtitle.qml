// Active window title
import Quickshell 1.0
Item {
    width: title.paintedWidth
    Text { id: title; text: Exec.json('../scripts/wm-active-window.sh').title }
}
