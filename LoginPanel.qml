import QtQuick 2.15
import QtQuick.Controls 2.15

Item {
    id: root
    width: 1920
    height: 1080

    property string username: "randomerror"

    property var sessionOptions: []
    property var sessionModelIndices: []
    property int selectedSessionIndex: -1
    readonly property int sessionIndex: selectedSessionIndex >= 0 && selectedSessionIndex < sessionModelIndices.length ? sessionModelIndices[selectedSessionIndex] : -1

    property var otherOptions: ["Other...", "Sleep", "Restart", "Shutdown"]
    property string statusMessage: "ACCESS\nDENIED"//"YOU ARE\nGAY"
    property bool powerActionsEnabled: true

    property color fieldColor: "#e8351d"
    property color textColor: "#05090c"
    property color accentColor: "#d6c4c2"

    FontLoader {
        id: statusFont
        source: "fonts/InstrumentSerif-Regular.ttf"
    }
    FontLoader {
        id: tagFont
        source: "fonts/DotGothic16-Regular.ttf"
    }

    signal loginRequested(string username, string password, int sessionIndex)
    signal shutdownRequested()
    signal restartRequested()
    signal sleepRequested()
    //signal virtualKeyboardRequested()

    readonly property int centerX: root.width/2
    readonly property int centerY: root.height/2
    readonly property int padX: 50
    readonly property int padY: 225

    MouseArea {
        anchors.fill: parent
        z: -1

        onClicked: {
            sessionTile.menuOpen = false
            otherTile.menuOpen = false
            root.forceActiveFocus()
        }
    }

    ControlTile {
        id: usernameTile
        x: centerX - padX/2 - usernameTile.width
        y: centerY + padY
        mode: "input"
        labelText: "《 用户名 》"
        placeholderText: "USERNAME"
        valueText: root.username
        onTextChanged: root.username = text
        onSubmitted: root.login()
        onTabRequested: passwordTile.focusInput()
    }

     ControlTile {
         id: passwordTile
         x: centerX + padX/2
         y: centerY + padY
         mode: "input"
         labelText: "《 密码 》"
         tagText: "PASSWORD"
         placeholderText: "PASSWORD"
         passwordMode: true
         onSubmitted: root.login()
         onTabRequested: usernameTile.focusInput()
     }

    Button {
        id: loginButton

        width: 30
        height: loginButton.width
        x: passwordTile.x + passwordTile.width - loginButton.width
        y: passwordTile.y + passwordTile.height - loginButton.height
        z: 60

        background: Rectangle {
            anchors.fill: parent
            color: loginButton.down ? root.accentColor : root.fieldColor
        }

        text: "➤"
        contentItem: Text {
            text: loginButton.text
            font.pixelSize: 20
            font.bold: true
            font.family: tagFont.name

            color: loginButton.down ? root.fieldColor : root.textColor

            horizontalAlignment: Text.AlignHCenter
            verticalAlignment: Text.AlignVCenter
        }

        onClicked: root.login()
    }

    ControlTile {
      id: sessionTile
      x: centerX - padX/2 - 2*usernameTile.width - padX
      y: centerY + padY
      mode: "dropdown"
      z: menuOpen ? 50 : 0
      labelText: "《 会话 》"
      tagText: "SELECT SESSION"
      options: root.sessionOptions
      selectedIndex: root.selectedSessionIndex
      onSelectionChanged: root.selectedSessionIndex = index
    }

    ControlTile {
         id: otherTile
         x: centerX + padX/2 + padX + passwordTile.width
         y: centerY + padY
         mode: "dropdown"
         z: menuOpen ? 50 : 0
         labelText: "《 其他 》"
         tagText: "OTHER..."
         options: root.otherOptions

          onSelectionChanged: function(index) {
            switch (root.otherOptions[index]) {
            case "Sleep":
                root.sleepRequested()
                console.log ("Sleep requested.")
                break

            case "Restart":
                root.restartRequested()
                console.log ("Restart requested.")
                break

            case "Shutdown":
                root.shutdownRequested()
                console.log ("ShutDown requested.")
                break
            }
        }
    }

    Rectangle {
        id: spacer

        width: 4*passwordTile.width + 3*padX
        height: 3

        x: centerX - spacer.width/2
        y: centerY + padY + 46

        color: root.fieldColor
        opacity: 0.9

    }

    Rectangle {
        id: statusBox

        width: root.width
        height: root.height
        x: 0
        y: 0
        z: 69

        color: root.fieldColor
        opacity: 0

        Text {
            id: statusText

            anchors.horizontalCenter: parent.horizontalCenter
            y: 0

            text: root.statusMessage
            color: root.textColor

            font.family: statusFont.name
            font.pixelSize: 450
            lineHeight: 0.7

            horizontalAlignment: Text.AlignHCenter
            wrapMode: Text.WordWrap
        }
    }

    SequentialAnimation {
        id: statusFlash

        NumberAnimation {
            target: statusBox
            property: "opacity"
            from: 0
            to: 1
            duration: 60
        }

        PauseAnimation {
            duration: 240
        }

        NumberAnimation {
            target: statusBox
            property: "opacity"
            from: 1
            to: 0
            duration: 400
        }
    }

    function flashStatus(message) {
        root.statusMessage = message

        statusFlash.stop()
        statusBox.opacity = 0
        statusFlash.start()
    }

    function login() {
      console.log ("Login requested.")
      console.log("Selected dropdown index:", root.selectedSessionIndex)
      console.log("Actual SDDM session index:", root.sessionIndex)

      if (usernameTile.text.trim().length === 0) {
        flashStatus("USERNAME\nREQUIRED")
        usernameTile.focusInput()
        return
      }

      if (passwordTile.text.length === 0) {
        flashStatus("PASSWORD\nREQUIRED")
        passwordTile.focusInput()
        return
      }

      if (typeof sddm === "undefined") {
        console.log("SDDM API unavailable. Are we running inside sddm-greeter?")
        flashStatus("SDDM API\nNOT FOUND")
        return
      }

      if (root.sessionIndex < 0) {
        flashStatus("SESSION\nUNAVAILABLE")
        return
      }

      sddm.login(
        usernameTile.text,
        passwordTile.text,
        root.sessionIndex
      )
    }

    Component.onCompleted: {
        passwordTile.focusInput()
    }

  Connections {
    target: typeof sddm !== "undefined" ? sddm : null

    function onLoginFailed () {
      root.flashStatus ("ACCESS\nDENIED")

      passwordTile.text = ""
      passwordTile.focusInput()
    }
  }

  Repeater {
    id: sessionProbe
    model: typeof sessionModel !== "undefined" ? sessionModel : 0

    delegate: Item {
      property string sessionFile: file
      property string sessionName: name

      Component.onCompleted: {
        root.registerSession (index, sessionFile, sessionName)
      }
    }
  }

  function registerSession(modelIndex, sessionFile, sessionName) {
    var filename = String(sessionFile).split("/").pop()

    console.log("Session:", modelIndex, filename, sessionName)

    if (filename !== "plasmawayland.desktop")
      return

    root.sessionOptions = root.sessionOptions.concat([sessionName])
    root.sessionModelIndices = root.sessionModelIndices.concat([modelIndex])

    if (root.selectedSessionIndex === -1)
      root.selectedSessionIndex = 0

    console.log("Registered Wayland session at SDDM index:", modelIndex)
  }
  
  function performPowerAction(action) {
    if (typeof sddm === "undefined") {
        flashStatus("SDDM API\nUNAVAILABLE")
        return
    }

    if (!root.powerActionsEnabled) {
        console.log("Power action suppressed:", action)
        flashStatus("POWER ACTION\nDISABLED")
        return
    }

    switch (action) {
    case "Sleep":
        if (sddm.canSuspend)
            sddm.suspend()
        else
            flashStatus("SLEEP\nUNAVAILABLE")
        break

    case "Restart":
        if (sddm.canReboot)
            sddm.reboot()
        else
            flashStatus("RESTART\nUNAVAILABLE")
        break

    case "Shutdown":
        if (sddm.canPowerOff)
            sddm.powerOff()
        else
            flashStatus("SHUTDOWN\nUNAVAILABLE")
        break
    }
  }

  onShutdownRequested: root.performPowerAction("Shutdown")
  onRestartRequested: root.performPowerAction("Restart")
  onSleepRequested: root.performPowerAction("Sleep")
}
