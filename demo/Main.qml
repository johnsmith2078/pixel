import QtQuick 6.5
import QtQuick.Window 6.5
import PixelUI 1.0

Window {
    id: window

    width: 320 * PixelTheme.scaleFactor
    height: 200 * PixelTheme.scaleFactor
    visible: true
    title: "PixelUI Demo"
    color: PixelTheme.bgDark

    PixelPanel {
        id: panel
        anchors.centerIn: parent

        width: 220 * PixelTheme.scaleFactor
        height: 130 * PixelTheme.scaleFactor
        title: "SYSTEM PANEL"
        showTitleBar: true

        Column {
            anchors.fill: parent
            spacing: PixelTheme.spacing

            PixelText {
                text: "Power online"
                color: PixelTheme.textPrimary
                font.pixelSize: PixelTheme.fontSmall
            }

            PixelProgressBar {
                id: progress
                width: parent.width
                value: 35
                showValueText: true
            }

            PixelButton {
                id: boostButton
                text: "Boost +10"
                onClicked: {
                    const next = progress.value + 10
                    progress.value = next > progress.to ? progress.from : next
                }
            }
        }
    }
}
