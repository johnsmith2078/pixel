import QtQuick 6.5

Item {
    id: root

    signal activated(int index, string text)

    property var model: []
    property int currentIndex: -1

    property int borderSlice: PixelTheme.borderSlice
    property int padding: 2 * PixelTheme.scaleFactor
    property int itemHeight: 14 * PixelTheme.scaleFactor
    property int itemSpacing: 1 * PixelTheme.scaleFactor

    property bool interactive: true

    property url backgroundSource: "assets/images/panel_bg.png"

    readonly property int count: Array.isArray(root.model) ? root.model.length : 0

    function itemText(index) {
        if (index < 0 || index >= root.count) {
            return ""
        }

        const entry = root.model[index]
        if (entry === null || entry === undefined) {
            return ""
        }

        if (typeof entry === "string" || typeof entry === "number" || typeof entry === "boolean") {
            return String(entry)
        }

        if (entry.text !== undefined) {
            return String(entry.text)
        }

        if (entry.label !== undefined) {
            return String(entry.label)
        }

        return String(entry)
    }

    onModelChanged: {
        if (root.count === 0) {
            root.currentIndex = -1
        } else if (root.currentIndex < 0 || root.currentIndex >= root.count) {
            root.currentIndex = 0
        }
    }

    implicitWidth: 136 * PixelTheme.scaleFactor
    implicitHeight: 96 * PixelTheme.scaleFactor

    width: implicitWidth
    height: implicitHeight

    BorderImage {
        anchors.fill: parent
        source: root.backgroundSource
        smooth: false

        border.left: root.borderSlice
        border.right: root.borderSlice
        border.top: root.borderSlice
        border.bottom: root.borderSlice

        horizontalTileMode: BorderImage.Stretch
        verticalTileMode: BorderImage.Stretch
    }

    Flickable {
        id: flick
        anchors.fill: parent
        anchors.margins: root.borderSlice + root.padding

        clip: true
        interactive: root.interactive
        boundsBehavior: Flickable.StopAtBounds

        contentWidth: width
        contentHeight: listColumn.implicitHeight

        Column {
            id: listColumn
            width: flick.width
            spacing: root.itemSpacing

            Repeater {
                model: root.count

                PixelListItem {
                    required property int index

                    width: listColumn.width
                    height: root.itemHeight

                    text: root.itemText(index)
                    selected: index === root.currentIndex

                    onClicked: {
                        root.currentIndex = index
                        root.activated(index, text)
                    }
                }
            }
        }
    }
}
