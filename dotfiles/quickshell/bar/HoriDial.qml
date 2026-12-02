import QtQuick
import QtQuick.Layouts
import QtQuick.Controls

Item {
    id: root

    implicitWidth: 240
    width: parent.width
    height: 30


    property real value: 0
    property string iconText: ""
    property string tooltipText: ""

    property color trackColor: "#3a3a3a"
    property color progressColor: "#59a6ff"
    property color iconColor: "#ffffff"

    // track
    Rectangle {
        id: track
        anchors.right: root.right
        anchors.verticalCenter: root.verticalCenter
        height: 25
        // radius: height/2
        border.width: 2
        border.color: progressColor
        width: parent.width
        color: "#00000000"
    }


    //progress bar
    Rectangle {
        id: progress
        anchors.leftMargin: 5
        anchors.left: root.left
        anchors.verticalCenter: root.verticalCenter
        height: 15
        // radius: height/2
        border.width: 2
        border.color: progressColor
        width: (parent.width-10)*value
        color: progressColor
    }
}
