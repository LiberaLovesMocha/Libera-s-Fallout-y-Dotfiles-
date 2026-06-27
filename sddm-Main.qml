import QtQuick 2.0
import SddmComponents 2.0

Rectangle {
    color: "#000000"
    width: 1920
    height: 1080

    property int sessionIndex: sessionModel.lastIndex

    Connections {
        target: sddm
        function onLoginFailed() {
            passField.text = ""
            passField.focus = true
        }
    }

    Text {
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.top: parent.top
        anchors.topMargin: 80
        text: "ARCH LINUX"
        color: "#7ab830"
        font.pixelSize: 28
        font.family: "JetBrainsMono Nerd Font Mono"
        font.letterSpacing: 8
    }

    Column {
        anchors.centerIn: parent
        spacing: 16

        Text {
            width: 320
            color: "#4a7a20"
            text: "session"
            font.pixelSize: 13
            font.family: "JetBrainsMono Nerd Font Mono"
            font.letterSpacing: 4
            horizontalAlignment: Text.AlignHCenter
        }

        Rectangle {
            width: 320
            height: 36
            color: "#0a0a0a"
            border.color: "#3a6015"
            border.width: 1
            Text {
                anchors.centerIn: parent
                text: sessionModel.data(sessionModel.index(sessionIndex, 0), Qt.DisplayRole) || "hyprland"
                color: "#c8b87a"
                font.family: "JetBrainsMono Nerd Font Mono"
                font.pixelSize: 13
            }
            MouseArea {
                anchors.fill: parent
                onClicked: sessionIndex = (sessionIndex + 1) % sessionModel.rowCount()
            }
        }

        Text {
            width: 320
            color: "#4a7a20"
            text: "login"
            font.pixelSize: 13
            font.family: "JetBrainsMono Nerd Font Mono"
            font.letterSpacing: 4
            horizontalAlignment: Text.AlignHCenter
        }

        Rectangle {
            width: 320
            height: 36
            color: "#0a0a0a"
            border.color: "#3a6015"
            border.width: 1
            TextInput {
                id: userField
                anchors.centerIn: parent
                width: 300
                text: userModel.lastUser
                horizontalAlignment: TextInput.AlignHCenter
                color: "#c8b87a"
                font.family: "JetBrainsMono Nerd Font Mono"
                font.pixelSize: 13
                Keys.onReturnPressed: passField.focus = true
            }
        }

        Text {
            width: 320
            color: "#4a7a20"
            text: "password"
            font.pixelSize: 13
            font.family: "JetBrainsMono Nerd Font Mono"
            font.letterSpacing: 4
            horizontalAlignment: Text.AlignHCenter
        }

        Rectangle {
            width: 320
            height: 36
            color: "#0a0a0a"
            border.color: "#3a6015"
            border.width: 1
            TextInput {
                id: passField
                anchors.centerIn: parent
                width: 300
                echoMode: TextInput.Password
                horizontalAlignment: TextInput.AlignHCenter
                color: "#c8b87a"
                font.family: "JetBrainsMono Nerd Font Mono"
                font.pixelSize: 13
                Keys.onReturnPressed: sddm.login(userField.text, passField.text, sessionIndex)
            }
        }

        Rectangle {
            width: 320
            height: 36
            color: "#0d150a"
            border.color: "#3a6015"
            border.width: 1
            Text {
                anchors.centerIn: parent
                text: "[ login ]"
                color: "#7ab830"
                font.family: "JetBrainsMono Nerd Font Mono"
                font.pixelSize: 13
                font.letterSpacing: 4
            }
            MouseArea {
                anchors.fill: parent
                onClicked: sddm.login(userField.text, passField.text, sessionIndex)
            }
        }
    }

    Text {
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 40
        color: "#4a7a20"
        font.family: "JetBrainsMono Nerd Font Mono"
        font.pixelSize: 13
        font.letterSpacing: 4
        text: Qt.formatDateTime(new Date(), "ddd MM.dd  HH:mm")
    }
}
