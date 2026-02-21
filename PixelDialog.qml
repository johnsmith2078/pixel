import QtQuick 6.5

Item {
    id: root

    default property alias contentData: bodySlot.data

    signal accepted()
    signal rejected()
    signal opened()
    signal closed()

    property bool open: false
    property bool modal: true

    property int dialogWidth: 200 * PixelTheme.scaleFactor
    property alias title: panel.title

    property string message: ""
    property string acceptText: "OK"
    property string rejectText: "Cancel"

    property bool showRejectButton: false
    property bool closeOnOverlayPress: false

    anchors.fill: parent
    visible: root.open || root.opacity > 0
    enabled: root.open
    opacity: root.open ? 1 : 0
    z: 3000

    Behavior on opacity {
        NumberAnimation {
            duration: 100
            easing.type: Easing.Linear
        }
    }

    onOpenChanged: {
        if (root.open) {
            root.opened()
        } else {
            root.closed()
        }
    }

    Rectangle {
        anchors.fill: parent
        visible: root.modal
        color: "#80000000"
    }

    MouseArea {
        anchors.fill: parent
        enabled: root.open && root.closeOnOverlayPress

        onClicked: {
            root.open = false
        }
    }

    PixelPanel {
        id: panel
        anchors.centerIn: parent

        width: root.dialogWidth
        title: "Dialog"
        showTitleBar: true

        Column {
            width: parent.width
            spacing: PixelTheme.spacing

            PixelText {
                width: parent.width
                visible: root.message.length > 0

                text: root.message
                color: PixelTheme.textPrimary
                horizontalAlignment: Text.AlignLeft
                verticalAlignment: Text.AlignTop
                wrapMode: Text.Wrap
                maximumLineCount: 4
                font.pixelSize: PixelTheme.fontSmall
            }

            Item {
                id: bodySlot
                width: parent.width
                implicitHeight: childrenRect.height
                height: implicitHeight
            }

            Row {
                spacing: PixelTheme.spacing
                anchors.horizontalCenter: parent.horizontalCenter

                PixelButton {
                    text: root.acceptText
                    onClicked: {
                        root.accepted()
                        root.open = false
                    }
                }

                PixelButton {
                    visible: root.showRejectButton
                    text: root.rejectText
                    onClicked: {
                        root.rejected()
                        root.open = false
                    }
                }
            }
        }
    }
}
