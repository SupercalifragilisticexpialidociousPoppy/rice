import QtQuick 2.15

/* One visual primitive for every login control. */
Item {
    FontLoader {
        id: chineseFont
        source: "fonts/DotGothic16-Regular.ttf"
    }
    FontLoader {
        id: tagFont
        source: "fonts/QuinqueFive.ttf"
    }


    id: tile

    width: 350
    height: 90
    property int titleWidth: width
    property int titleHeight: 60
    property int controlWidth: width
    property int controlHeight: height - titleHeight

    // Appearance is supplied by LoginPanel so the palette is defined once.
    property string mode: "button" // "button", "input", or "dropdown"
    property string labelText: "〈 空白 〉"
    property string tagText: "B L A N K"
    property string placeholderText: ""
    property string valueText: ""
    property bool passwordMode: false
    property var options: []
    property int selectedIndex: 0

    property color fieldColor: "#e8351d"
    property color textColor: "#05090c"
    property color accentColor: "#d6c4c2"
    property string chineseFontFamily: chineseFont.name
    property string tagFontFamily: tagFont.name
    property int chineseFontSize: 35
    property int tagFontSize: 15

    property bool clickedState: false
    property bool menuOpen: false
    readonly property bool highlighted: clickedState || menuOpen || input.activeFocus

    property alias text: input.text
    function focusInput() { input.forceActiveFocus() }

    signal activated()
    signal submitted()
    signal selectionChanged(int index)
    signal tabRequested()

    Text {
        id: heading
        x: 0
        y: 0
        width: parent.width
        height: 40
        text: tile.labelText
        color: tile.fieldColor
        font.family: tile.chineseFontFamily
        font.pixelSize: tile.chineseFontSize
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
        elide: Text.ElideRight
    }

    Rectangle {
        id: controlSurface
        x: 0
        y: titleHeight
        width: tile.controlWidth
        height: tile.controlHeight
        color: tile.highlighted ? tile.accentColor : tile.fieldColor
        //border.color: tile.highlighted ? tile.fieldColor : tile.accentColor
        //border.width: 2
        opacity: 0.9

        // Button: same surface, fonts, geometry, and inversion as every field.
        Text {
            anchors.fill: parent
            visible: tile.mode === "button"
            text: tile.tagText
            color: tile.textColor
            font.family: tile.tagFontFamily
            font.pixelSize: tile.tagFontSize
            horizontalAlignment: Text.AlignHCenter
            verticalAlignment: Text.AlignVCenter
            elide: Text.ElideRight
        }

        MouseArea {
            anchors.fill: parent
            visible: tile.mode === "button"
            cursorShape: Qt.PointingHandCursor
            onClicked: {
                tile.clickedState = true
                tile.activated()
            }
        }

        // Text input.
        TextInput {
            id: input
            x: 16
            y: 0
            width: parent.width - 32
            height: parent.height
            visible: tile.mode === "input"
            text: tile.valueText
            color: tile.highlighted ? tile.fieldColor : tile.textColor
            opacity: 0.9
            selectionColor: tile.fieldColor
            selectedTextColor: tile.accentColor
            font.family: tile.tagFontFamily
            font.pixelSize: tile.tagFontSize
            verticalAlignment: TextInput.AlignVCenter
            selectByMouse: true
            clip: true
            echoMode: tile.passwordMode ? TextInput.Password : TextInput.Normal
            passwordCharacter: "*"
            onAccepted: tile.submitted()

            Text {
                anchors.fill: parent
                visible: input.text.length === 0 && !input.activeFocus
                text: tile.placeholderText
                color: tile.highlighted ? tile.fieldColor : tile.textColor
                font: input.font
                verticalAlignment: Text.AlignVCenter
                elide: Text.ElideRight
            }

            Keys.onTabPressed: {
                tile.tabRequested()
            }
        }

        // Dropdown display; popup rows are generated below the surface.
        Text {
            id: dropdownText
            x: 16
            y: 0
            width: parent.width - 52
            height: parent.height
            visible: tile.mode === "dropdown"
            text: tile.selectedIndex >= 0 && tile.selectedIndex < tile.options.length
                  ? tile.options[tile.selectedIndex] : tile.tagText
            color: tile.highlighted ? tile.fieldColor : tile.textColor
            font.family: tile.tagFontFamily
            font.pixelSize: tile.tagFontSize
            verticalAlignment: Text.AlignVCenter
            elide: Text.ElideRight
        }

        Text {
            anchors.right: parent.right
            anchors.rightMargin: 16
            anchors.verticalCenter: parent.verticalCenter
            visible: tile.mode === "dropdown"
            text: tile.menuOpen ? "▲" : "▼"
            color: tile.highlighted ? tile.fieldColor : tile.textColor
            font.family: tile.tagFontFamily
            font.pixelSize: tile.tagFontSize
        }

        MouseArea {
            anchors.fill: parent
            visible: tile.mode === "dropdown"
            cursorShape: Qt.PointingHandCursor
            onClicked: {
                tile.menuOpen = !tile.menuOpen
                tile.clickedState = false
            }
        }
    }

    // Dropdown menu uses the same palette and tag font as the main surface.
    Rectangle {
        id: popup
        x: 0
        y: controlSurface.y + controlSurface.height
        width: controlSurface.width
        height: Math.min(tile.options.length * 42, 210)
        visible: tile.mode === "dropdown" && tile.menuOpen
        color: tile.accentColor
        border.color: tile.fieldColor
        border.width: 2
        opacity: 0.9
        z: 20

        ListView {
            anchors.fill: parent
            clip: true
            model: tile.options
            delegate: Rectangle {
                width: popup.width
                height: 42
                color: optionMouse.containsMouse ? tile.fieldColor : tile.accentColor

                Text {
                    anchors.fill: parent
                    anchors.leftMargin: 16
                    anchors.rightMargin: 12
                    text: modelData
                    color: optionMouse.containsMouse ? tile.accentColor : tile.fieldColor
                    font.family: tile.tagFontFamily
                    font.pixelSize: tile.tagFontSize
                    verticalAlignment: Text.AlignVCenter
                    elide: Text.ElideRight
                }

                MouseArea {
                    id: optionMouse
                    anchors.fill: parent
                    hoverEnabled: true
                    onClicked: {
                        tile.menuOpen = false
                        tile.selectionChanged(index)
                    }
                }
            }
        }
    }
}
