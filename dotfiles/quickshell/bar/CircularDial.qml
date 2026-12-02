import QtQuick
import QtQuick.Controls

Item {
    id: root

    width: 30
    height: 30

    property bool interactive: true

    property real value: 0
    property string iconText: ""
    property string tooltipText: ""
    property real step: 0.05

    // geometry
    property real ringRadius: 10
    property real ringWidth: 3
    property real gapDegrees: 40

    // color
    // property color trackColor: "#3a3a3a"
    property color trackColor: Colors.md3.inverse_on_surface
    property color progressColor: "#ffffff"
    Component.onCompleted: console.log("value:", Colors.base16.base0B, typeof Colors.base16.base0B)
    property color iconColor: "#ffffff"


    signal adjusted(real newValue)
    signal activated()

    property real displayValue: value
    Behavior on displayValue {
        NumberAnimation { duration: 250; easing.type: Easing.OutCubic }
    }
    
    //background
    Rectangle {
        anchors.fill: parent
        radius: width / 2
        color: Colors.md3.background
    }

    // brightning on hover
    Rectangle {
        anchors.fill: parent
        radius: width / 2
        color: "#ffffff"
        opacity: mouseArea.containsMouse ? 0.08 : 0
        Behavior on opacity {
            NumberAnimation {
                duration: 120;
                easing.type: Easing.OutCubic
            }
        }
    }

    Canvas {
        id: dial
        anchors.fill: parent
        antialiasing: true

        onPaint: {
            const ctx = getContext("2d")
            ctx.reset()

            const centerX = width / 2
            const centerY = height / 2

            const gapRad = root.gapDegrees * Math.PI / 180
            const startAngle = Math.PI / 2 + gapRad
            const sweepAngle = (2*Math.PI) - (2 * gapRad)

            ctx.lineCap = "round"
            ctx.lineWidth = root.ringWidth

            ctx.strokeStyle = root.trackColor
            ctx.beginPath()
            ctx.arc(centerX, centerY, root.ringRadius, startAngle, startAngle+sweepAngle)
            ctx.stroke()

            if (root.displayValue> 0) {
                ctx.strokeStyle = root.progressColor
                ctx.beginPath()
                ctx.arc(centerX, centerY, root.ringRadius, startAngle, startAngle+sweepAngle*displayValue)
                ctx.stroke()
            }
        }
        Connections {
            target: root
            function onDisplayValueChanged() { dial.requestPaint() }
            function onProgressColorChanged() { dial.requestPaint() }
        }
    }

    Text {
        anchors.centerIn: parent
        text: root.iconText
        font.pixelSize: 10
        color: root.iconColor
        scale: mouseArea.pressed ? 0.85 : 1
        Behavior on scale {
            NumberAnimation {
                duration: 100
                easing.type: Easing.OutQuad
            }
        }
    }

    MouseArea {
        id: mouseArea
        anchors.fill: parent
        enabled: root.interactive
        cursorShape: root.interactive? Qt.PointingHandCursor : Qt.ArrowCursor
        hoverEnabled: root.interactive

        onClicked: root.activated()

        onWheel: wheel => {
            const direction = wheel.angleDelta.y !== 0 ? wheel.angleDelta.y : wheel.angleDelta.x;
            if (direction === 0)
                return;

            const proposed = root.value + (direction > 0 ? root.step : -root.step);
            root.adjusted(Math.max(0, Math.min(proposed, 1)));

            wheel.accepted = true;
        }

        ToolTip.visible: mouseArea.containsMouse && root.tooltipText.length > 0
        ToolTip.text: root.tooltipText
        ToolTip.delay: 400
    }  
}

