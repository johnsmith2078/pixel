import QtQuick 6.5

Item {
    id: root

    signal moved(real position)

    property bool vertical: true

    property real position: 0
    property real size: 0.25
    property real minimumSize: 0.1

    property int thickness: 8 * PixelTheme.scaleFactor
    property int minThumbPixels: 10 * PixelTheme.scaleFactor

    readonly property real clampedPosition: Math.max(0, Math.min(1, root.position))
    readonly property real clampedSize: Math.max(0, Math.min(1, Math.max(root.size, root.minimumSize)))

    readonly property int trackLength: root.vertical ? root.height : root.width
    readonly property int thumbLength: Math.max(root.minThumbPixels, Math.round(root.trackLength * root.clampedSize))
    readonly property int maxTravel: Math.max(0, root.trackLength - root.thumbLength)
    readonly property int thumbOffset: Math.round(root.maxTravel * root.clampedPosition)

    function setPositionByCoordinate(coord) {
        if (root.maxTravel <= 0) {
            root.position = 0
            root.moved(root.position)
            return
        }

        let ratio = (coord - root.thumbLength / 2) / root.maxTravel
        ratio = Math.max(0, Math.min(1, ratio))

        if (ratio !== root.position) {
            root.position = ratio
            root.moved(root.position)
        }
    }

    onPositionChanged: {
        const next = Math.max(0, Math.min(1, root.position))
        if (next !== root.position) {
            root.position = next
        }
    }

    onSizeChanged: {
        const next = Math.max(0, Math.min(1, root.size))
        if (next !== root.size) {
            root.size = next
        }
    }

    implicitWidth: root.vertical ? root.thickness : 80 * PixelTheme.scaleFactor
    implicitHeight: root.vertical ? 80 * PixelTheme.scaleFactor : root.thickness

    width: implicitWidth
    height: implicitHeight

    Rectangle {
        anchors.fill: parent
        color: PixelTheme.bgMid
        border.width: PixelTheme.scaleFactor
        border.color: PixelTheme.borderDark
        antialiasing: false
    }

    Rectangle {
        id: thumb

        x: root.vertical ? 0 : root.thumbOffset
        y: root.vertical ? root.thumbOffset : 0

        width: root.vertical ? root.width : root.thumbLength
        height: root.vertical ? root.thumbLength : root.height

        color: mouseArea.pressed ? PixelTheme.borderLight : PixelTheme.panelFill
        border.width: PixelTheme.scaleFactor
        border.color: PixelTheme.borderLight
        antialiasing: false
    }

    MouseArea {
        id: mouseArea
        anchors.fill: parent
        enabled: root.enabled

        onPressed: (mouse) => {
            root.setPositionByCoordinate(root.vertical ? mouse.y : mouse.x)
        }

        onPositionChanged: (mouse) => {
            if (mouse.buttons & Qt.LeftButton) {
                root.setPositionByCoordinate(root.vertical ? mouse.y : mouse.x)
            }
        }
    }
}
