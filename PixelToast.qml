import QtQuick 6.5

Item {
    id: root

    signal shown(string text)
    signal hidden()

    property alias text: label.text
    property alias font: label.font
    property alias textColor: label.color

    property bool showing: false
    property bool autoHide: true
    property int duration: 1800

    property color backgroundColor: PixelTheme.bgMid
    property color borderColor: PixelTheme.borderLight

    property int paddingHorizontal: 6 * PixelTheme.scaleFactor
    property int paddingVertical: 3 * PixelTheme.scaleFactor

    property int _activeDuration: duration

    visible: opacity > 0
    opacity: root.showing ? 1 : 0
    z: 3000

    Behavior on opacity {
        NumberAnimation {
            duration: 120
            easing.type: Easing.Linear
        }
    }

    implicitWidth: label.implicitWidth + root.paddingHorizontal * 2
    implicitHeight: label.implicitHeight + root.paddingVertical * 2

    width: implicitWidth
    height: implicitHeight

    function show(message, durationMs) {
        if (message !== undefined) {
            label.text = String(message)
        }

        if (durationMs !== undefined) {
            root._activeDuration = Math.max(200, Number(durationMs))
        } else {
            root._activeDuration = root.duration
        }

        root.showing = true
        root.shown(label.text)

        if (root.autoHide) {
            hideTimer.restart()
        } else {
            hideTimer.stop()
        }
    }

    function hide() {
        if (!root.showing) {
            return
        }

        root.showing = false
        hideTimer.stop()
        root.hidden()
    }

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

        text: "Toast"
        color: PixelTheme.textPrimary
        horizontalAlignment: Text.AlignLeft
        verticalAlignment: Text.AlignVCenter
        elide: Text.ElideRight
        font.pixelSize: PixelTheme.fontSmall
        renderType: Text.NativeRendering
        antialiasing: false
    }

    Timer {
        id: hideTimer
        interval: root._activeDuration
        repeat: false
        onTriggered: root.hide()
    }
}
