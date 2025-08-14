// Theme loader using Catppuccin colors
import QtQuick 2.0
QtObject {
    property var colors: JSON.parse(File.read("styles/colors.json"))
}
