import QtQuick 6.5

Item {
    id: root

    signal clicked()
    signal toggled(bool checked)

    property bool checked: false
    property bool autoToggle: true

    property alias text: label.text
    property alias font: label.font
    property alias textColor: label.color

    property int trackWidth: 24 * PixelTheme.scaleFactor
    property int trackHeight: 12 * PixelTheme.scaleFactor
    property int thumbPadding: 2 * PixelTheme.scaleFactor
    property int spacing: 4 * PixelTheme.scaleFactor

    readonly property int thumbSize: trackHeight - thumbPadding * 2

    implicitWidth: trackWidth + spacing + label.implicitWidth
    implicitHeight: Math.max(trackHeight, label.implicitHeight)

    width: implicitWidth
    height: implicitHeight

    onCheckedChanged: toggled(checked)

    Rectangle {
        id: track
        width: root.trackWidth
        height: root.trackHeight
        y: Math.floor((root.height - height) / 2)

        radius: 0
        color: root.checked ? PixelTheme.success : PixelTheme.bgMid
        border.width: PixelTheme.scaleFactor
        border.color: root.enabled ? PixelTheme.borderLight : PixelTheme.textDisabled
        antialiasing: false
    }

    Rectangle {
        id: thumb
        width: root.thumbSize
        height: root.thumbSize
        y: track.y + root.thumbPadding

        x: root.checked
           ? track.x + track.width - root.thumbPadding - width
           : track.x + root.thumbPadding

        color: root.enabled ? PixelTheme.textPrimary : PixelTheme.textDisabled
        border.width: PixelTheme.scaleFactor
        border.color: PixelTheme.borderDark
        antialiasing: false

        Behavior on x {
            NumberAnimation {
                duration: 90
                easing.type: Easing.Linear
            }
        }
    }

    PixelText {
        id: label
        anchors.left: track.right
        anchors.leftMargin: root.spacing
        anchors.verticalCenter: track.verticalCenter

        text: "Switch"
        color: root.enabled ? PixelTheme.textPrimary : PixelTheme.textDisabled
        font.pixelSize: PixelTheme.fontSmall
        renderType: Text.NativeRendering
        antialiasing: false
    }

    MouseArea {
        anchors.fill: parent
        enabled: root.enabled

        onClicked: {
            if (root.autoToggle) {
                root.checked = !root.checked
            }
            root.clicked()
        }
    }
}
