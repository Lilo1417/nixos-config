import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Services.Pam

Item {
    id: shim
    property string themePath: ""
    property var config: ({})
    readonly property bool isQuickshell: true

    function loadConfig(path) {
        var xhr = new XMLHttpRequest();
        xhr.onreadystatechange = function () {
            if (xhr.readyState === XMLHttpRequest.DONE) {
                var parsed = {};
                if (xhr.status === 200 || xhr.status ===0) {
                    var lines = xhr.responseText.split("\n");
                    for (var i = 0; i< lines.length; i++) {
                        var line = lines[i].trim();
                        if (line.startsWith("[") || line === "") continue;
                        var parts = line.split("=");
                        if (parts.length === 2) parsed[parts[0].trim()] = parts[1].trim();
                    }
                }
                shim.config = parsed;
            }
        };
        xhr.open("GET", "file://" + path + "/theme.conf", true);
        xhr.send();
    }

    onThemePathChanged: loadConfig(themePath)

    property var userModel: ListModel {
        id: internalUserModel
        property string lastUser: Quickshell.env("USER") || "you"
        property int lastIndex: 0
        function rowCount() { return count; }
        Component.onCompleted: append({ name: lastUser, realName: lastUser })
    }
    property var sessionModel: ListModel {
        id: internalSessionModel
        property int lastIndex: 0
        function rowCount() { return count; }
        Component.onCompleted: append({ name: "Session" })
    }

    property var sddm: QtObject {
        signal loginFailed()
        signal loginSucceeded() 

        function login(user, password, sessionIndex) {
            pam.user = user;
            pam.pendingPassword = password;
            pam.start();
        }
        function reboot() {}
        function poweroff() {}
    }

    PamContext {
        id: pam
        property string pendingPassword: ""
        onResponseRequiredChanged: {
            if (responseRequired && pendingPassword !== "") {
                respond(pendingPassword);
                pendingPassword = ""
            }
        }

        onCompleted: (result) => {
            if (result === PamResult.Success) {
                console.log("login suceeded")
                shim.sddm.loginSucceeded();
            }
            else shim.sddm.loginFailed();
        }
    }
}
