// Audio volume module
import Quickshell 1.0
Item {
    width: txt.paintedWidth
    Text { id: txt; text: Exec.json('../scripts/audio.sh').volume + '%' }
}
