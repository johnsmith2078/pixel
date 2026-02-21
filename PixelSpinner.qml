import QtQuick 6.5

Item {
    id: root

    property bool running: true
    property int segmentCount: 8
    property color color: PixelTheme.textPrimary

    property int lineLength: 4 * PixelTheme.scaleFactor
    property int lineThickness: 2 * PixelTheme.scaleFactor
    property int radius: 7 * PixelTheme.scaleFactor

    property int duration: 800
    property int phase: 0

    implicitWidth: (root.radius + root.lineLength + root.lineThickness) * 2
    implicitHeight: implicitWidth

    width: implicitWidth
    height: implicitHeight

    Timer {
        interval: Math.max(40, Math.round(root.duration / Math.max(1, root.segmentCount)))
        running: root.running
        repeat: true

        onTriggered: {
            root.phase = (root.phase + 1) % Math.max(1, root.segmentCount)
        }
    }

    Repeater {
        model: root.segmentCount

        Rectangle {
            required property int index

            width: root.lineLength
            height: root.lineThickness
            radius: Math.floor(height / 2)

            readonly property int distance: (index - root.phase + root.segmentCount) % root.segmentCount

            x: root.width / 2 + Math.cos((index / root.segmentCount) * Math.PI * 2) * root.radius - width / 2
            y: root.height / 2 + Math.sin((index / root.segmentCount) * Math.PI * 2) * root.radius - height / 2

            rotation: (index / root.segmentCount) * 360
            transformOrigin: Item.Center

            color: root.color
            opacity: 1.0 - (distance / Math.max(1, root.segmentCount))
            antialiasing: false
        }
    }
}
