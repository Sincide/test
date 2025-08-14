// Power profile indicator
import Quickshell 1.0
Item {
    width: txt.paintedWidth
    Text { id: txt; text: Exec.json('../scripts/power.sh').profile }
}
