// Brightness control
import Quickshell 1.0
Item {
    width: txt.paintedWidth
    Text { id: txt; text: Exec.json('../scripts/backlight.sh').percent + '%' }
    MouseArea { anchors.fill: parent; onWheel: Exec.spawn('../scripts/backlight.sh', ['wheel', wheel.angleDelta.y]) }
}
