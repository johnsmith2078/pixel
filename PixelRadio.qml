import QtQuick 6.5

Item {
    id: root

    signal clicked()
    signal toggled(bool checked)

    property bool checked: false
    property bool autoExclusive: true
    property string groupName: ""

    property alias text: label.text
    property alias font: label.font
    property alias textColor: label.color

    property int dotSize: 10 * PixelTheme.scaleFactor
    property int spacing: 4 * PixelTheme.scaleFactor

    implicitWidth: dotSize + spacing + label.implicitWidth
    implicitHeight: Math.max(dotSize, label.implicitHeight)

    width: implicitWidth
    height: implicitHeight

    function uncheckPeers() {
        if (!root.autoExclusive || root.groupName.length === 0 || !root.parent) {
            return
        }

        for (let i = 0; i < root.parent.children.length; i += 1) {
            const child = root.parent.children[i]
            if (child !== root
                    && child.groupName !== undefined
                    && child.checked !== undefined
                    && child.groupName === root.groupName) {
                child.checked = false
            }
        }
    }

    onCheckedChanged: {
        if (root.checked) {
            root.uncheckPeers()
        }
        root.toggled(root.checked)
    }

    Rectangle {
        id: outerDot
        width: root.dotSize
        height: root.dotSize
        y: Math.floor((root.height - height) / 2)

        radius: width / 2
        color: mouseArea.pressed ? PixelTheme.bgMid : PixelTheme.panelFill
        border.width: PixelTheme.scaleFactor
        border.color: root.enabled ? PixelTheme.borderLight : PixelTheme.textDisabled
        antialiasing: false

        Rectangle {
            width: Math.max(2 * PixelTheme.scaleFactor, outerDot.width / 2)
            height: width
            anchors.centerIn: parent
            radius: width / 2
            visible: root.checked
            color: root.enabled ? PixelTheme.success : PixelTheme.textDisabled
            antialiasing: false
        }
    }

    PixelText {
        id: label
        anchors.left: outerDot.right
        anchors.leftMargin: root.spacing
        anchors.verticalCenter: outerDot.verticalCenter

        text: "Radio"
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
            if (root.autoExclusive) {
                root.checked = true
            } else {
                root.checked = !root.checked
            }
            root.clicked()
        }
    }
}
