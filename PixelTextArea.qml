import QtQuick 6.5

Item {
    id: root

    property alias text: editor.text
    property alias font: editor.font
    property alias textColor: editor.color
    property alias readOnly: editor.readOnly
    property alias wrapMode: editor.wrapMode
    property alias selectByMouse: editor.selectByMouse

    property string placeholderText: ""
    property color placeholderColor: PixelTheme.textDisabled

    property url backgroundSource: "assets/images/panel_bg.png"
    property int borderSlice: PixelTheme.borderSlice
    property int padding: 3 * PixelTheme.scaleFactor

    property bool focusOnPress: true

    implicitWidth: 136 * PixelTheme.scaleFactor
    implicitHeight: 72 * PixelTheme.scaleFactor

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
        anchors.margins: root.borderSlice + root.padding
        clip: true

        Flickable {
            id: flick
            anchors.fill: parent
            clip: true

            interactive: contentHeight > height
            boundsBehavior: Flickable.StopAtBounds
            contentWidth: width
            contentHeight: Math.max(height, editor.contentHeight)

            TextEdit {
                id: editor
                width: flick.width
                height: Math.max(implicitHeight, flick.height)

                text: ""
                color: PixelTheme.textPrimary
                readOnly: false
                selectByMouse: true
                wrapMode: TextEdit.Wrap

                font.pixelSize: PixelTheme.fontSmall
                font.kerning: false
                font.hintingPreference: Font.PreferNoHinting

                renderType: Text.NativeRendering
                antialiasing: false

                selectionColor: PixelTheme.borderLight
                selectedTextColor: PixelTheme.bgDark
            }
        }

        PixelText {
            anchors.fill: parent
            visible: root.placeholderText.length > 0 && editor.text.length === 0

            text: root.placeholderText
            color: root.placeholderColor
            wrapMode: Text.Wrap
            horizontalAlignment: Text.AlignLeft
            verticalAlignment: Text.AlignTop
            font.pixelSize: editor.font.pixelSize
            renderType: Text.NativeRendering
            antialiasing: false
        }

        Connections {
            target: editor

            function onCursorRectangleChanged() {
                const cursorTop = editor.cursorRectangle.y
                const cursorBottom = editor.cursorRectangle.y + editor.cursorRectangle.height

                if (cursorTop < flick.contentY) {
                    flick.contentY = cursorTop
                } else if (cursorBottom > flick.contentY + flick.height) {
                    flick.contentY = cursorBottom - flick.height
                }
            }
        }
    }

    MouseArea {
        anchors.fill: parent
        enabled: root.enabled && root.focusOnPress
        acceptedButtons: Qt.LeftButton

        onPressed: (mouse) => {
            const localX = mouse.x - viewport.x
            const localY = mouse.y - viewport.y + flick.contentY

            editor.forceActiveFocus()
            editor.cursorPosition = editor.positionAt(localX, localY)
            mouse.accepted = false
        }
    }
}
