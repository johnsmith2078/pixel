import QtQuick 6.5

Item {
    id: root

    signal clicked()

    property alias text: label.text
    property alias font: label.font
    property alias textColor: label.color

    property bool selected: false

    property color normalColor: "transparent"
    property color hoverColor: PixelTheme.bgMid
    property color selectedColor: PixelTheme.bgMid

    property int paddingHorizontal: 4 * PixelTheme.scaleFactor
    property int paddingVertical: 2 * PixelTheme.scaleFactor

    implicitWidth: label.implicitWidth + root.paddingHorizontal * 2
    implicitHeight: Math.max(12 * PixelTheme.scaleFactor, label.implicitHeight + root.paddingVertical * 2)

    width: implicitWidth
    height: implicitHeight

    Rectangle {
        anchors.fill: parent
        color: root.selected
               ? root.selectedColor
               : (mouseArea.containsMouse ? root.hoverColor : root.normalColor)

        border.width: root.selected ? PixelTheme.scaleFactor : 0
        border.color: PixelTheme.borderLight
        antialiasing: false
    }

    PixelText {
        id: label
        anchors.fill: parent
        anchors.leftMargin: root.paddingHorizontal
        anchors.rightMargin: root.paddingHorizontal
        anchors.topMargin: root.paddingVertical
        anchors.bottomMargin: root.paddingVertical

        text: "List Item"
        color: root.enabled ? PixelTheme.textPrimary : PixelTheme.textDisabled
        horizontalAlignment: Text.AlignLeft
        verticalAlignment: Text.AlignVCenter
        elide: Text.ElideRight
        font.pixelSize: PixelTheme.fontSmall
        renderType: Text.NativeRendering
        antialiasing: false
    }

    MouseArea {
        id: mouseArea
        anchors.fill: parent
        enabled: root.enabled
        hoverEnabled: true

        onClicked: root.clicked()
    }
}
