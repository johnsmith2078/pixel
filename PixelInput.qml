import QtQuick 6.5

Item {
    id: root

    signal accepted()

    property alias text: input.text
    property alias font: input.font
    property alias textColor: input.color
    property alias readOnly: input.readOnly
    property alias maximumLength: input.maximumLength
    property alias echoMode: input.echoMode
    property alias inputMethodHints: input.inputMethodHints
    property alias validator: input.validator

    property string placeholderText: ""
    property color placeholderColor: PixelTheme.textDisabled

    property url backgroundSource: "assets/images/panel_bg.png"
    property int borderSlice: PixelTheme.borderSlice
    property int paddingHorizontal: 4 * PixelTheme.scaleFactor
    property int paddingVertical: 3 * PixelTheme.scaleFactor

    property bool focusOnPress: true

    implicitWidth: 112 * PixelTheme.scaleFactor
    implicitHeight: Math.max(
        input.implicitHeight + (paddingVertical + borderSlice) * 2,
        14 * PixelTheme.scaleFactor
    )

    width: implicitWidth
    height: implicitHeight

    BorderImage {
        anchors.fill: parent
        source: root.backgroundSource
        smooth: false

        border.left: root.borderSlice
        border.right: root.borderSlice
        border.top: root.borderSlice
        border.bottom: root.borderSlice

        horizontalTileMode: BorderImage.Stretch
        verticalTileMode: BorderImage.Stretch
    }

    Item {
        id: viewport
        anchors.fill: parent
        anchors.leftMargin: root.borderSlice + root.paddingHorizontal
        anchors.rightMargin: root.borderSlice + root.paddingHorizontal
        anchors.topMargin: root.borderSlice + root.paddingVertical
        anchors.bottomMargin: root.borderSlice + root.paddingVertical
        clip: true

        TextInput {
            id: input
            anchors.fill: parent

            text: ""
            color: PixelTheme.textPrimary
            readOnly: false
            selectByMouse: true

            font.pixelSize: PixelTheme.fontSmall
            font.kerning: false
            font.hintingPreference: Font.PreferNoHinting

            renderType: Text.NativeRendering
            antialiasing: false

            selectionColor: PixelTheme.borderLight
            selectedTextColor: PixelTheme.bgDark

            onAccepted: root.accepted()
        }

        PixelText {
            id: placeholder
            anchors.fill: parent
            visible: root.placeholderText.length > 0 && input.text.length === 0

            text: root.placeholderText
            color: root.placeholderColor
            elide: Text.ElideRight
            horizontalAlignment: Text.AlignLeft
            verticalAlignment: Text.AlignVCenter
            font.pixelSize: input.font.pixelSize
            renderType: Text.NativeRendering
            antialiasing: false
        }
    }

    MouseArea {
        anchors.fill: parent
        enabled: root.enabled && root.focusOnPress
        acceptedButtons: Qt.LeftButton

        onPressed: (mouse) => {
            input.forceActiveFocus()
            input.cursorPosition = input.positionAt(
                mouse.x - viewport.x,
                mouse.y - viewport.y
            )
            mouse.accepted = false
        }
    }
}
