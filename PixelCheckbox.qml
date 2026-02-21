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

    property int boxSize: 10 * PixelTheme.scaleFactor
    property int spacing: 4 * PixelTheme.scaleFactor

    implicitWidth: boxSize + spacing + label.implicitWidth
    implicitHeight: Math.max(boxSize, label.implicitHeight)

    width: implicitWidth
    height: implicitHeight

    onCheckedChanged: toggled(checked)

    Rectangle {
        id: box
        width: root.boxSize
        height: root.boxSize
        y: Math.floor((root.height - height) / 2)

        color: mouseArea.pressed ? PixelTheme.bgMid : PixelTheme.panelFill
        border.width: PixelTheme.scaleFactor
        border.color: root.enabled ? PixelTheme.borderLight : PixelTheme.textDisabled
        antialiasing: false

        Rectangle {
            anchors.fill: parent
            anchors.margins: 2 * PixelTheme.scaleFactor
            visible: root.checked
            color: root.enabled ? PixelTheme.success : PixelTheme.textDisabled
            antialiasing: false
        }
    }

    PixelText {
        id: label
        anchors.left: box.right
        anchors.leftMargin: root.spacing
        anchors.verticalCenter: box.verticalCenter

        text: "Checkbox"
        color: root.enabled ? PixelTheme.textPrimary : PixelTheme.textDisabled
        font.pixelSize: PixelTheme.fontSmall
        renderType: Text.NativeRendering
        antialiasing: false
    }

    MouseArea {
        id: mouseArea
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
