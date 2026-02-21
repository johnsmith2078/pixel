import QtQuick 6.5

Item {
    id: root

    signal moved(real value)

    property real from: 0
    property real to: 100
    property real value: 0
    property real stepSize: 1

    property int padding: 2 * PixelTheme.scaleFactor
    property int trackHeight: 4 * PixelTheme.scaleFactor
    property int handleSize: 10 * PixelTheme.scaleFactor

    property color trackColor: PixelTheme.bgMid
    property color fillColor: PixelTheme.success
    property color handleColor: PixelTheme.textPrimary

    readonly property real range: to - from
    readonly property real normalizedValue: {
        if (root.range <= 0) {
            return 0
        }
        return Math.max(0, Math.min(1, (root.value - root.from) / root.range))
    }

    function clampValue(nextValue) {
        if (root.to <= root.from) {
            return root.from
        }

        let clamped = Math.max(root.from, Math.min(root.to, nextValue))
        if (root.stepSize > 0) {
            const steps = Math.round((clamped - root.from) / root.stepSize)
            clamped = root.from + steps * root.stepSize
            clamped = Math.max(root.from, Math.min(root.to, clamped))
        }

        return clamped
    }

    function setValueByX(mouseX) {
        const usableWidth = root.width - root.padding * 2 - root.handleSize
        if (usableWidth <= 0 || root.to <= root.from) {
            root.value = root.from
            root.moved(root.value)
            return
        }

        let ratio = (mouseX - root.padding - root.handleSize / 2) / usableWidth
        ratio = Math.max(0, Math.min(1, ratio))

        root.value = root.clampValue(root.from + ratio * root.range)
        root.moved(root.value)
    }

    onFromChanged: root.value = root.clampValue(root.value)
    onToChanged: root.value = root.clampValue(root.value)
    onStepSizeChanged: root.value = root.clampValue(root.value)

    implicitWidth: 120 * PixelTheme.scaleFactor
    implicitHeight: Math.max(14 * PixelTheme.scaleFactor, root.handleSize)

    width: implicitWidth
    height: implicitHeight

    Rectangle {
        id: track
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.leftMargin: root.padding
        anchors.rightMargin: root.padding
        anchors.verticalCenter: parent.verticalCenter

        height: root.trackHeight
        color: root.trackColor
        border.width: PixelTheme.scaleFactor
        border.color: PixelTheme.borderDark
        antialiasing: false
    }

    Rectangle {
        anchors.left: track.left
        anchors.verticalCenter: track.verticalCenter

        width: Math.round(track.width * root.normalizedValue)
        height: track.height
        color: root.fillColor
        antialiasing: false
    }

    Rectangle {
        id: handle
        width: root.handleSize
        height: root.handleSize

        x: root.padding + Math.round((root.width - root.padding * 2 - width) * root.normalizedValue)
        y: Math.round((root.height - height) / 2)

        color: root.handleColor
        border.width: PixelTheme.scaleFactor
        border.color: PixelTheme.borderDark
        antialiasing: false
    }

    MouseArea {
        anchors.fill: parent
        enabled: root.enabled

        onPressed: (mouse) => {
            root.setValueByX(mouse.x)
        }

        onPositionChanged: (mouse) => {
            if (mouse.buttons & Qt.LeftButton) {
                root.setValueByX(mouse.x)
            }
        }
    }
}
