import QtQuick 6.5

Item {
    id: root

    default property alias contentData: pageContainer.data

    signal tabChanged(int index, string text)

    property var model: []
    property int currentIndex: root.count > 0 ? 0 : -1

    property int borderSlice: PixelTheme.borderSlice
    property int tabPaddingHorizontal: 6 * PixelTheme.scaleFactor
    property int tabPaddingVertical: 3 * PixelTheme.scaleFactor
    property int tabSpacing: 2 * PixelTheme.scaleFactor
    property int contentPadding: 4 * PixelTheme.scaleFactor
    property bool autoManagePages: true

    readonly property int count: Array.isArray(root.model) ? root.model.length : 0

    function tabText(index) {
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

    function updatePages() {
        if (!root.autoManagePages) {
            return
        }

        for (let i = 0; i < pageContainer.children.length; i += 1) {
            const child = pageContainer.children[i]
            if (child && child.visible !== undefined) {
                child.visible = i === root.currentIndex
            }
        }
    }

    onModelChanged: {
        if (root.count === 0) {
            root.currentIndex = -1
        } else if (root.currentIndex < 0 || root.currentIndex >= root.count) {
            root.currentIndex = 0
        }
    }

    onCurrentIndexChanged: {
        root.updatePages()

        if (root.currentIndex >= 0 && root.currentIndex < root.count) {
            root.tabChanged(root.currentIndex, root.tabText(root.currentIndex))
        }
    }

    implicitWidth: Math.max(96 * PixelTheme.scaleFactor, tabRow.implicitWidth)
    implicitHeight: tabRow.implicitHeight + root.tabSpacing + contentFrame.implicitHeight

    width: implicitWidth
    height: implicitHeight

    Row {
        id: tabRow
        anchors.left: parent.left
        anchors.right: parent.right
        spacing: root.tabSpacing

        Repeater {
            model: root.count

            Item {
                required property int index

                readonly property bool active: index === root.currentIndex

                implicitWidth: Math.max(
                    40 * PixelTheme.scaleFactor,
                    tabLabel.implicitWidth + (root.tabPaddingHorizontal + root.borderSlice) * 2
                )
                implicitHeight: Math.max(
                    12 * PixelTheme.scaleFactor,
                    tabLabel.implicitHeight + (root.tabPaddingVertical + root.borderSlice) * 2
                )

                width: implicitWidth
                height: implicitHeight

                BorderImage {
                    anchors.fill: parent
                    source: active ? "assets/images/button_pressed.png" : "assets/images/button_normal.png"
                    smooth: false

                    border.left: root.borderSlice
                    border.right: root.borderSlice
                    border.top: root.borderSlice
                    border.bottom: root.borderSlice

                    horizontalTileMode: BorderImage.Stretch
                    verticalTileMode: BorderImage.Stretch
                }

                PixelText {
                    id: tabLabel
                    anchors.fill: parent
                    anchors.leftMargin: root.tabPaddingHorizontal + root.borderSlice
                    anchors.rightMargin: root.tabPaddingHorizontal + root.borderSlice
                    anchors.topMargin: root.tabPaddingVertical + root.borderSlice
                    anchors.bottomMargin: root.tabPaddingVertical + root.borderSlice

                    text: root.tabText(index)
                    color: PixelTheme.textPrimary
                    horizontalAlignment: Text.AlignHCenter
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
                    }
                }
            }
        }
    }

    Item {
        id: contentFrame
        anchors.top: tabRow.bottom
        anchors.topMargin: root.tabSpacing
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.bottom: parent.bottom

        implicitHeight: 48 * PixelTheme.scaleFactor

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

        Item {
            anchors.fill: parent
            anchors.margins: root.borderSlice + root.contentPadding
            clip: true

            Item {
                id: pageContainer
                anchors.fill: parent

                onChildrenChanged: {
                    root.updatePages()
                }
            }
        }
    }

    Component.onCompleted: {
        root.updatePages()
    }
}
