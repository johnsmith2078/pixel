import QtQuick 6.5

Item {
    id: root

    signal activated(int index, string text)

    property var model: []
    property int currentIndex: root.count > 0 ? 0 : -1
    readonly property int count: Array.isArray(root.model) ? root.model.length : 0
    readonly property string currentText: optionText(root.currentIndex)

    property bool opened: false

    property url backgroundSource: "assets/images/button_normal.png"
    property url openedBackgroundSource: "assets/images/button_pressed.png"
    property int borderSlice: PixelTheme.borderSlice
    property int paddingHorizontal: 6 * PixelTheme.scaleFactor
    property int paddingVertical: 4 * PixelTheme.scaleFactor
    property int optionHeight: 14 * PixelTheme.scaleFactor
    property int maxVisibleOptions: 6

    function optionText(index) {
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
            root.opened = false
        } else if (root.currentIndex < 0 || root.currentIndex >= root.count) {
            root.currentIndex = 0
        }
    }

    onCurrentIndexChanged: {
        if (root.count === 0) {
            root.currentIndex = -1
        } else if (root.currentIndex < 0) {
            root.currentIndex = 0
        } else if (root.currentIndex >= root.count) {
            root.currentIndex = root.count - 1
        }
    }

    implicitWidth: 120 * PixelTheme.scaleFactor
    implicitHeight: Math.max(
        14 * PixelTheme.scaleFactor,
        label.implicitHeight + (root.paddingVertical + root.borderSlice) * 2
    )

    width: implicitWidth
    height: implicitHeight

    BorderImage {
        anchors.fill: parent
        source: root.opened ? root.openedBackgroundSource : root.backgroundSource
        smooth: false

        border.left: root.borderSlice
        border.right: root.borderSlice
        border.top: root.borderSlice
        border.bottom: root.borderSlice

        horizontalTileMode: BorderImage.Stretch
        verticalTileMode: BorderImage.Stretch
    }

    PixelText {
        id: label
        anchors.left: parent.left
        anchors.right: arrow.left
        anchors.verticalCenter: parent.verticalCenter
        anchors.leftMargin: root.paddingHorizontal + root.borderSlice
        anchors.rightMargin: root.paddingHorizontal

        text: root.currentText
        color: root.enabled ? PixelTheme.textPrimary : PixelTheme.textDisabled
        horizontalAlignment: Text.AlignLeft
        elide: Text.ElideRight
        font.pixelSize: PixelTheme.fontSmall
        renderType: Text.NativeRendering
        antialiasing: false
    }

    PixelText {
        id: arrow
        anchors.right: parent.right
        anchors.rightMargin: root.paddingHorizontal + root.borderSlice
        anchors.verticalCenter: parent.verticalCenter

        text: root.opened ? "^" : "v"
        color: root.enabled ? PixelTheme.textAccent : PixelTheme.textDisabled
        horizontalAlignment: Text.AlignRight
        font.pixelSize: PixelTheme.fontSmall
        renderType: Text.NativeRendering
        antialiasing: false
    }

    MouseArea {
        anchors.fill: parent
        enabled: root.enabled && root.count > 0

        onClicked: {
            root.opened = !root.opened
        }
    }

    Item {
        id: popup
        visible: root.opened
        z: 1200

        x: 0
        y: root.height + 2 * PixelTheme.scaleFactor
        width: root.width
        height: Math.min(root.maxVisibleOptions, root.count) * root.optionHeight + root.borderSlice * 2

        BorderImage {
            anchors.fill: parent
            source: "assets/images/panel_bg.png"
            smooth: false

            border.left: root.borderSlice
            border.right: root.borderSlice
            border.top: root.borderSlice
            border.bottom: root.borderSlice

            horizontalTileMode: BorderImage.Stretch
            verticalTileMode: BorderImage.Stretch
        }

        Flickable {
            id: optionsFlick
            anchors.fill: parent
            anchors.margins: root.borderSlice
            clip: true

            contentWidth: width
            contentHeight: optionsColumn.implicitHeight
            interactive: contentHeight > height
            boundsBehavior: Flickable.StopAtBounds

            Column {
                id: optionsColumn
                width: optionsFlick.width
                spacing: 0

                Repeater {
                    model: root.count

                    Item {
                        required property int index

                        width: optionsColumn.width
                        height: root.optionHeight

                        Rectangle {
                            anchors.fill: parent
                            color: index === root.currentIndex ? PixelTheme.bgMid : "transparent"
                            antialiasing: false
                        }

                        PixelText {
                            anchors.fill: parent
                            anchors.leftMargin: root.paddingHorizontal
                            anchors.rightMargin: root.paddingHorizontal

                            text: root.optionText(index)
                            color: root.enabled ? PixelTheme.textPrimary : PixelTheme.textDisabled
                            horizontalAlignment: Text.AlignLeft
                            verticalAlignment: Text.AlignVCenter
                            elide: Text.ElideRight
                            font.pixelSize: PixelTheme.fontSmall
                            renderType: Text.NativeRendering
                            antialiasing: false
                        }

                        MouseArea {
                            anchors.fill: parent
                            enabled: root.enabled

                            onClicked: {
                                root.currentIndex = index
                                root.opened = false
                                root.activated(index, root.optionText(index))
                            }
                        }
                    }
                }
            }
        }
    }
}
