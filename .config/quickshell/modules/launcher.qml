// Application launcher button
import Quickshell 1.0
Item {
    width: btn.paintedWidth
    Text { id: btn; text: '\u2318'; MouseArea { anchors.fill: parent; onClicked: Exec.spawn('fuzzel') } }
}
