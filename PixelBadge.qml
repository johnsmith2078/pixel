import QtQuick 6.5

Item {
    id: root

    property alias text: label.text
    property alias font: label.font
    property alias textColor: label.color

    property color backgroundColor: PixelTheme.bgMid
    property color borderColor: PixelTheme.borderLight

    property int paddingHorizontal: 4 * PixelTheme.scaleFactor
    property int paddingVertical: 2 * PixelTheme.scaleFactor
    property int minWidth: 0

    implicitWidth: Math.max(root.minWidth, label.implicitWidth + root.paddingHorizontal * 2)
    implicitHeight: label.implicitHeight + root.paddingVertical * 2

    width: implicitWidth
    height: implicitHeight

    Rectangle {
        anchors.fill: parent
        color: root.backgroundColor
        border.width: PixelTheme.scaleFactor
        border.color: root.borderColor
        antialiasing: false
    }

    PixelText {
        id: label
        anchors.fill: parent
        anchors.leftMargin: root.paddingHorizontal
        anchors.rightMargin: root.paddingHorizontal
        anchors.topMargin: root.paddingVertical
        anchors.bottomMargin: root.paddingVertical

        text: "Badge"
        color: PixelTheme.textPrimary
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
        elide: Text.ElideRight
        font.pixelSize: PixelTheme.fontSmall
        renderType: Text.NativeRendering
        antialiasing: false
    }
}
