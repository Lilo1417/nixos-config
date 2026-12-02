import QtQuick
import QtQuick.Window
import SddmComponents
import QtQuick.Effects

Rectangle {
    id: root

    property var colors: isQuickshell ? shellRoot.colors : "null"

    property bool isQuickshell: typeof sddm === "undefined" || sddm.hostmName === undefined

    visible: true
    width: Screen.width
    height: Screen.height
    color: "transparent"

    readonly property real s: height / 768
    property real ui: 0

    Component.onCompleted: {
        introAnim.start();
        if(typeof keyboard !== "undefined") keyboard.numLock = true;
    }

    SequentialAnimation {
        id: introAnim
        PauseAnimation {
            duration: 300
        }
        NumberAnimation {
            target: root
            property: "ui"
            from: 0; to: 1
            duration: 700
            easing.type: Easing.InOutQuad
        }
    }



    ListView {
        id: userHelper
        model: typeof userModel !== "undefined" ? userModel : null
        currentIndex: typeof userModel !== "undefined" ? userModel.lastIndex : 0
        width: 1; height: 1; visible: false
        delegate: Item { property string uName: model.name || ""}
        keyNavigationWraps: true
    }

    Repeater {
        id: sessionHelper
        model: typeof sessionModel !== "undefined" ? sessionModel : null
        delegate: Item {
            property string sName: model.name || ""
        }
    }

    Connections {
        target: typeof sddm !== "undefined" ? sddm : null

        function onLoginFailed() {
            console.log("Login failed")
            root.errorMessage = "LOGIN FAILED"
            loginCard.passwordReset()
            loginCard.shakeAnim()
            errTimer.start()
        }

        function onLoginSucceeded() {
            console.log("Login Successful.")
            loginCard.passwordReset()
        }
    }
    property int currentSessionIndex: (typeof sessionModel !== "undefined" && sessionModel.lastIndex>= 0) ? sessionModel.lastIndex : 0
    LoginCard {
        z: 1
        id: loginCard
        s: root.s
        ui: root.ui
        errorMessage: root.errorMessage
        userName: userHelper.currentItem ? userHelper.currentItem.uName : "userMain"
        sessionName: sessionHelper.count > 0 ? sessionHelper.itemAt(currentSessionIndex).sName : "session"

        colors: parent.colors

        onCycleUserRequest: {
            userHelper.incrementCurrentIndex()
        }
        onCycleSessionRequest: {
            currentSessionIndex = (currentSessionIndex + 1) % sessionHelper.count
        }
        onLoginRequest: (password) => {
            if(typeof sddm !== "undefined") {
                let user = userHelper.currentItem ? userHelper.currentItem.uName : userModel.lastUser
                sddm.login(user, password,  loginCard.sessionName)
            }
            else {
                console.log("unlock pressed")
            }
        }
    }
    property string errorMessage: ""


   Timer { id: errTimer; interval: 3000; onTriggered: root.errorMessage = "" }

   Image {
       id: backgroundImage
       anchors.fill: parent
       fillMode: Image.Pad
       source: "wallpaper.jpg"
   }
   MultiEffect {
        source: backgroundImage
        anchors.fill: loginCard
        blurEnabled: true
        blurMax: 120
        blur: 1.0
   }

   // BackgroundImage {
   //     anchors.fill: parent
   //     z: -1
   // }
}
