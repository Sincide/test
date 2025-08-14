// Battery percentage
import Quickshell 1.0
Item {
    width: txt.paintedWidth
    Text { id: txt; text: Exec.json('../scripts/battery.sh').percent + '%' }
}
