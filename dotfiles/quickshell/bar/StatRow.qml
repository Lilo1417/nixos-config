import QtQuick
import QtQuick.Layouts
import qs.modules.services 

RowLayout {
    id: root

    property string label
    property string value

    implicitWidth: labelText.implicitWidth + separator.Layout.minimumWidth + valueText.implicitWidth + spacing * 2

    spacing: 4

    property color textColor: Colors.md3.primary

    Text {
        id: labelText
        text: root.label
        color: textColor
        Layout.alignment: Qt.AlignLeft
    }

    Text {
        id: cpuSeparator
        color: textColor
        clip: true
        horizontalAlignment: Text.AlignHCenter
        Layout.fillWidth: true
        Layout.minimumWidth: dashMetrics.advanceWidth * 3

        text: "-".repeat(Math.max(
            3,
            Math.floor(width / dashMetrics.advanceWidth)
        ))
        
        TextMetrics {
            id: dashMetrics
            font: separator.font
            text: "-"
        }
    }

    Text {
        id: valueText
        text: root.value
        color: textColor
        horizontalAlignment: Text.AlignRight
        Layout.alignment: Qt.AlignRight
    }
}
