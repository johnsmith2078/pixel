import QtQuick 6.5

Item {
    id: root

    property alias text: label.text
    property alias textColor: label.color
    property alias font: label.font

    property bool running: spinner.running
    property int spacing: 4 * PixelTheme.scaleFactor

    implicitWidth: spinner.implicitWidth + (label.visible ? root.spacing + label.implicitWidth : 0)
    implicitHeight: Math.max(spinner.implicitHeight, label.implicitHeight)

    width: implicitWidth
    height: implicitHeight

    PixelSpinner {
        id: spinner
        anchors.left: parent.left
        anchors.verticalCenter: parent.verticalCenter

        running: root.running
    }

    PixelText {
        id: label
        anchors.left: spinner.right
        anchors.leftMargin: root.spacing
        anchors.verticalCenter: parent.verticalCenter

        text: "Loading..."
        color: PixelTheme.textPrimary
        font.pixelSize: PixelTheme.fontSmall
        renderType: Text.NativeRendering
        antialiasing: false
    }
}
