import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15
import "."

Rectangle {
    id: root
    width: 1920
    height: 1080
    color: DesignTokens.bg0
    focus: true

    // ── state ────────────────────────────────────────────────────────────
    property int currentSessionIndex: sessionModel.lastIndex >= 0 ? sessionModel.lastIndex : 0
    property string currentUser: userModel.lastUser && userModel.lastUser.length > 0
        ? userModel.lastUser
        : (userModel.count > 0 ? userModel.data(userModel.index(0, 0), Qt.UserRole + 1) : "")
    property string currentIcon: ""
    property string errorText: ""

    // ── logic ─────────────────────────────────────────────────────────────
    function refreshUserMeta() {
        currentIcon = ""
        for (var i = 0; i < userModel.count; ++i) {
            var idx = userModel.index(i, 0)
            var name = userModel.data(idx, Qt.UserRole + 1)
            if (name === currentUser) {
                currentIcon = userModel.data(idx, Qt.UserRole + 4)
                return
            }
        }
    }

    function doLogin() {
        if (!userField.text || !passwordField.text) {
            errorText = "missing credentials"
            return
        }
        errorText = ""
        sddm.login(userField.text, passwordField.text, currentSessionIndex)
    }

    Component.onCompleted: {
        refreshUserMeta()
        passwordField.forceActiveFocus()
    }

    Connections {
        target: sddm
        function onLoginFailed() {
            root.errorText = "authentication failed"
            passwordField.text = ""
            passwordField.forceActiveFocus()
        }
        function onLoginSucceeded() {
            root.errorText = ""
        }
    }

    // global key handler (only fires when no field is focused)
    Keys.onPressed: function(event) {
        if (userField.activeFocus || passwordField.activeFocus) return
        if (event.key === Qt.Key_R && sddm.canReboot) {
            sddm.reboot()
            event.accepted = true
        }
        if (event.key === Qt.Key_P && sddm.canPowerOff) {
            sddm.powerOff()
            event.accepted = true
        }
    }

    // ── background layers ─────────────────────────────────────────────────
    Image {
        anchors.fill: parent
        source: Qt.resolvedUrl("noctalia-wallpaper.jpg")
        fillMode: Image.PreserveAspectCrop
        opacity: 0.72
        smooth: true
    }

    Rectangle {
        anchors.fill: parent
        color: "#55110118"
    }

    Rectangle {
        anchors.fill: parent
        gradient: Gradient {
            GradientStop { position: 0.0;  color: "#33110118" }
            GradientStop { position: 0.55; color: "#66110118" }
            GradientStop { position: 1.0;  color: "#88110118" }
        }
    }

    // ── center layout ─────────────────────────────────────────────────────
    Column {
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.verticalCenter: parent.verticalCenter
        spacing: 0

        // phpont ASCII branding
        Text {
            id: phpontAscii
            anchors.horizontalCenter: parent.horizontalCenter
            width: Math.min(root.width * 0.80, 900)
            text: "██████╗ ██╗  ██╗██████╗  ██████╗ ███╗   ██╗████████╗
" +
                  "██╔══██╗██║  ██║██╔══██╗██╔═══██╗████╗  ██║╚══██╔══╝
" +
                  "██████╔╝███████║██████╔╝██║   ██║██╔██╗ ██║   ██║   
" +
                  "██╔═══╝ ██╔══██║██╔═══╝ ██║   ██║██║╚██╗██║   ██║   
" +
                  "██║     ██║  ██║██║     ╚██████╔╝██║ ╚████║   ██║   
" +
                  "╚═╝     ╚═╝  ╚═╝╚═╝      ╚═════╝ ╚═╝  ╚═══╝   ╚═╝   "
            color: DesignTokens.primary
            font.family: "DejaVu Sans Mono"
            font.pixelSize: root.width >= 1600 ? 15 : 12
            font.bold: true
            font.letterSpacing: 0
            lineHeight: 0.92
            renderType: Text.QtRendering
            horizontalAlignment: Text.AlignHCenter
            wrapMode: Text.NoWrap
            opacity: 0.96
            scale: paintedWidth > width ? width / paintedWidth : 1.0
            transformOrigin: Item.Top
        }

        Item { height: 20; width: 1 }

        // clock
        Text {
            id: clockText
            anchors.horizontalCenter: parent.horizontalCenter
            text: Qt.formatTime(new Date(), "hh:mm")
            color: DesignTokens.text0
            font.family: DesignTokens.font_mono
            font.pixelSize: 80
            font.weight: Font.Light
            font.letterSpacing: 4
        }

        // date
        Text {
            id: dateText
            anchors.horizontalCenter: parent.horizontalCenter
            text: Qt.formatDate(new Date(), "yyyy-MM-dd") + " " +
                  ["SUN","MON","TUE","WED","THU","FRI","SAT"][new Date().getDay()]
            color: DesignTokens.text1
            font.family: DesignTokens.font_mono
            font.pixelSize: 11
            font.letterSpacing: 2
            opacity: 0.80
        }

        Timer {
            id: clockTimer
            interval: 1000
            running: true
            repeat: true
            onTriggered: {
                var now = new Date()
                clockText.text = Qt.formatTime(now, "hh:mm")
                dateText.text = Qt.formatDate(now, "yyyy-MM-dd") + " " +
                                ["SUN","MON","TUE","WED","THU","FRI","SAT"][now.getDay()]
            }
        }

        Item { height: 22; width: 1 }

        // ── access panel ──────────────────────────────────────────────────
        Rectangle {
            id: panel
            width: 540
            implicitHeight: panelLayout.implicitHeight + 44
            radius: 0
            color: "#E60B1320"
            border.width: 1
            border.color: DesignTokens.primary
            anchors.horizontalCenter: parent.horizontalCenter

            ColumnLayout {
                id: panelLayout
                anchors.fill: parent
                anchors.margins: 22
                spacing: 0

                // header
                Text {
                    id: panelHeader
                    Layout.fillWidth: true
                    text: ":: UNLOCK ::"
                    color: DesignTokens.primary
                    font.family: DesignTokens.font_mono
                    font.pixelSize: 13
                    font.letterSpacing: 3
                }

                Item { Layout.preferredHeight: 10; Layout.fillWidth: true }

                // divider top
                Rectangle {
                    Layout.fillWidth: true
                    height: 1
                    color: DesignTokens.bg2
                    opacity: 0.9
                }

                Item { Layout.preferredHeight: 14; Layout.fillWidth: true }

                // user row
                Row {
                    Layout.fillWidth: true
                    spacing: 0

                    Text {
                        text: "> "
                        color: DesignTokens.primary
                        font.family: DesignTokens.font_mono
                        font.pixelSize: 15
                        width: 22
                        height: userField.height
                        verticalAlignment: Text.AlignVCenter
                    }

                    TextField {
                        id: userField
                        width: panel.width - 44 - 22
                        text: root.currentUser
                        color: DesignTokens.text0
                        selectedTextColor: DesignTokens.bg0
                        selectionColor: DesignTokens.primary
                        font.family: DesignTokens.font_mono
                        font.pixelSize: 15
                        leftPadding: 8
                        rightPadding: 8
                        topPadding: 10
                        bottomPadding: 10
                        placeholderText: "user"
                        placeholderTextColor: DesignTokens.text1

                        background: Rectangle {
                            radius: 0
                            color: "#CC101A2B"
                            border.width: 1
                            border.color: parent.activeFocus ? DesignTokens.secondary : DesignTokens.bg2
                        }

                        onTextChanged: {
                            root.currentUser = text
                            root.refreshUserMeta()
                        }

                        Keys.onTabPressed: passwordField.forceActiveFocus()
                    }
                }

                Item { Layout.preferredHeight: 12; Layout.fillWidth: true }

                // password row
                Row {
                    Layout.fillWidth: true
                    spacing: 0

                    Text {
                        text: "> "
                        color: DesignTokens.primary
                        font.family: DesignTokens.font_mono
                        font.pixelSize: 15
                        width: 22
                        height: passwordField.height
                        verticalAlignment: Text.AlignVCenter
                    }

                    TextField {
                        id: passwordField
                        width: panel.width - 44 - 22
                        color: DesignTokens.text0
                        selectedTextColor: DesignTokens.bg0
                        selectionColor: DesignTokens.primary
                        font.family: DesignTokens.font_mono
                        font.pixelSize: 15
                        leftPadding: 8
                        rightPadding: 8
                        topPadding: 10
                        bottomPadding: 10
                        echoMode: TextInput.Password
                        inputMethodHints: Qt.ImhHiddenText | Qt.ImhSensitiveData | Qt.ImhNoPredictiveText
                        passwordCharacter: "\u2022"
                        placeholderText: "password"
                        placeholderTextColor: DesignTokens.text1

                        background: Rectangle {
                            radius: 0
                            color: "#CC101A2B"
                            border.width: 1
                            border.color: parent.activeFocus ? DesignTokens.secondary : DesignTokens.bg2
                        }

                        onAccepted: root.doLogin()

                        Keys.onBacktabPressed: userField.forceActiveFocus()
                    }
                }

                Item { Layout.preferredHeight: 12; Layout.fillWidth: true }

                // error / status line
                Text {
                    id: statusLine
                    Layout.fillWidth: true
                    text: root.errorText.length > 0 ? "! " + root.errorText.toUpperCase() : ""
                    color: DesignTokens.error
                    font.family: DesignTokens.font_mono
                    font.pixelSize: 11
                    wrapMode: Text.Wrap
                    visible: root.errorText.length > 0
                }

                Item { Layout.preferredHeight: 10; Layout.fillWidth: true }

                // divider bottom
                Rectangle {
                    Layout.fillWidth: true
                    height: 1
                    color: DesignTokens.bg2
                    opacity: 0.9
                }

                Item { Layout.preferredHeight: 14; Layout.fillWidth: true }

                // hint row
                Row {
                    id: hintRow
                    Layout.fillWidth: true
                    spacing: 0

                    Text {
                        id: hintEnter
                        text: "[enter] unlock"
                        color: DesignTokens.text1
                        font.family: DesignTokens.font_mono
                        font.pixelSize: 11

                        MouseArea {
                            anchors.fill: parent
                            hoverEnabled: true
                            onClicked: root.doLogin()
                            onEntered: parent.color = DesignTokens.primary
                            onExited:  parent.color = DesignTokens.text1
                        }
                    }

                    Text {
                        text: "   "
                        color: DesignTokens.text1
                        font.family: DesignTokens.font_mono
                        font.pixelSize: 11
                        visible: sddm.canReboot || sddm.canPowerOff
                    }

                    Text {
                        id: hintReboot
                        text: "[r] reboot"
                        color: DesignTokens.text1
                        font.family: DesignTokens.font_mono
                        font.pixelSize: 11
                        visible: sddm.canReboot

                        MouseArea {
                            anchors.fill: parent
                            hoverEnabled: true
                            onClicked: sddm.reboot()
                            onEntered: parent.color = DesignTokens.warning
                            onExited:  parent.color = DesignTokens.text1
                        }
                    }

                    Text {
                        text: "   "
                        color: DesignTokens.text1
                        font.family: DesignTokens.font_mono
                        font.pixelSize: 11
                        visible: sddm.canReboot && sddm.canPowerOff
                    }

                    Text {
                        id: hintPower
                        text: "[p] power"
                        color: DesignTokens.text1
                        font.family: DesignTokens.font_mono
                        font.pixelSize: 11
                        visible: sddm.canPowerOff

                        MouseArea {
                            anchors.fill: parent
                            hoverEnabled: true
                            onClicked: sddm.powerOff()
                            onEntered: parent.color = DesignTokens.error
                            onExited:  parent.color = DesignTokens.text1
                        }
                    }
                }
            }
        }
    }
}
