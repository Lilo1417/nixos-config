import QtQuick
import QtQuick.Effects

Rectangle {
    id: card
    property real s: 1
    signal loginRequest(string Password)
    signal cycleUserRequest()
    signal cycleSessionRequest()
    property real ui: 0
    property string userName: "user"
    property string sessionName: "No session found"
    property string errorMessage: ""

    property var colors

    anchors.centerIn: parent
    width: parent.width * 0.4
    height: parent.height * 0.6
    radius: 32 * s
    color: "transparent"
    // border.color: isQuickshell ? colors.md3.primary : config.md3_primary
    // border.width: 2

    opacity: 1
    // opacity: ui
    transform: [
        Translate { id: shakeTranslate },
        Translate { y: (1-card.ui) * 30 }
    ]
    Rectangle {
        id: backgroundColor
        opacity: 0.4
        anchors.fill: parent
        color: isQuickshell ? colors.md3.background : config.md3_background
        border.color: "transparent"
        border.width: 10
        radius: 32 * s
    }
    Rectangle {
        id: borderColor
        anchors.fill: parent
        radius: 32 * s
        color: "transparent"
        border.color: isQuickshell ? colors.md3.primary : config.md3_primary
        border.width: 2
    }

    SequentialAnimation {
        id: shakeAnim
           NumberAnimation { target: shakeTranslate; property: "x"; to: 12; duration: 50 }
           NumberAnimation { target: shakeTranslate; property: "x"; to: -12; duration: 50 }
           NumberAnimation { target: shakeTranslate; property: "x"; to: 12; duration: 50 }
           NumberAnimation { target: shakeTranslate; property: "x"; to: -12; duration: 50 }
           NumberAnimation { target: shakeTranslate; property: "x"; to: 0; duration: 50 }
    }

    function passwordReset() {
        pwd.clear()
    }

    function shakeAnim() {
        shakeAnim.start()
    }

    Column {
        opacity: 1
        id: clock
        anchors.centerIn: parent
        anchors.verticalCenterOffset: -60 * card.s
        spacing: 8 * card.s

        Text {
            id: hourText
            anchors.horizontalCenter: parent.horizontalCenter
            text: Qt.formatTime(new Date(), "hh")
            font.pixelSize: 90 * card.s
            color: isQuickshell ? colors.md3.on_background : config.md3_on_background
        }
        Text {
            id: minText
            anchors.horizontalCenter: parent.horizontalCenter
            text: Qt.formatTime(new Date(), "mm")
            font.pixelSize: 90 * card.s
            color: isQuickshell ? colors.md3.primary : config.md3_primary
        }
        Timer {
            interval: 1000
            running: true
            repeat: true
            onTriggered: {
                let d = new Date();
                hourText.text = Qt.formatTime(d, "hh")
                minText.text = Qt.formatTime(d, "mm")
            }
        }
    }

   Text {
       id: errText
       anchors.top: clock.bottom
       anchors.topMargin: 2 * card.s
       anchors.horizontalCenter: parent.horizontalCenter
       text: card.errorMessage
       color: isQuickshell ? colors.md3.error : config.md3_error
       visible: card.errorMessage !== ""
   }

   Text {
       id: userText
       anchors.horizontalCenter: parent.horizontalCenter
       anchors.top: errText.bottom
       anchors.topMargin: 2 * card.s
       text: card.userName.toUpperCase()
       color: isQuickshell ? colors.md3.on_background : config.md3_on_background

       MouseArea { 
           anchors.fill: parent
           anchors.margins: -10
            onClicked: card.cycleUserRequest()
       }
   }
   Text {
       id: sessionText
       anchors.horizontalCenter: parent.horizontalCenter
       anchors.top: userText.bottom
       anchors.topMargin: 2 * card.s

       text: card.sessionName.toUpperCase()

        color: isQuickshell ? colors.md3.on_background : config.md3_on_background

       MouseArea { 
           anchors.fill: parent
           anchors.margins: -10
            onClicked: card.cycleSessionRequest()
       }
   }

    Rectangle {
        id: pwdBox
        anchors.horizontalCenter: parent.horizontalCenter
       anchors.top: sessionText.bottom
        anchors.topMargin: 5*card.s
        width: card.width*0.7
        height: 52*card.s
        radius: 26 * card.s

        color: "transparent"
        border.color: pwd.activeFocus ? (isQuickshell ? colors.md3.primary : config.md3_primary) : (isQuickshell ? colors.md3.on_primary : config.md3_on_primary)
        border.width: 1.5

         TextInput {
           id: pwd
           focus: true
           anchors.fill: parent
           anchors.leftMargin: 24 * card.s
           anchors.rightMargin: 24 * card.s
           anchors.horizontalCenter: parent.horizontalCenter

           horizontalAlignment: TextInput.AlignHCenter
           verticalAlignment: TextInput.AlignVCenter
           font.pixelSize: 18 * card.s
           color: "#ffffff"
           echoMode: TextInput.Password

           passwordCharacter: "•"
           clip: true

           onAccepted: card.loginRequest(text)
       }
    }
    Rectangle {
        id: loginBtn
        anchors.horizontalCenter: parent.horizontalCenter
       anchors.top: pwdBox.bottom
        anchors.topMargin: 10 * card.s
        width: card.width*0.7
        height: 52 * card.s
        radius: 26 * card.s
        color: isQuickshell ? 
        (loginMouse.pressed ? 
            colors.md3.on_primary_fixed : (loginMouse.containsMouse ? 
                colors.md3.on_primary_fixed_variant : colors.md3.surface_tint))
        : (loginMouse.pressed ?
            config.md3_on_primary_fixed : (loginMouse.containsMouse ?
                config.md3_on_primary_fixed_variant : config.md3_surface_tint))

        Text {
            anchors.centerIn: parent
            text: "UNLOCK"
            font.bold: true
            color: isQuickshell ? 
            (loginMouse.containsMouse ? colors.md3.on_background : colors.md3.on_primary)
            : (loginMouse.containsMouse ? config.md3_on_background : config.md3_on_primary)
        }

        MouseArea {
            id: loginMouse
            anchors.fill: parent
            hoverEnabled: true
            cursorShape: Qt.PointingHandCursor
            onClicked: card.loginRequest(pwd.text)
        }
    }
}
