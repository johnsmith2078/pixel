import QtQuick 6.5
import QtQuick.Window 6.5
import PixelUI 1.0

Window {
    id: window

    width: 520 * PixelTheme.scaleFactor
    height: 340 * PixelTheme.scaleFactor
    visible: true
    title: "PixelUI Component Gallery"
    color: PixelTheme.bgDark

    property string demoLog: "Ready"

    function setLog(message) {
        demoLog = message
    }

    Rectangle {
        anchors.fill: parent
        color: PixelTheme.bgDark
    }

    Repeater {
        model: Math.ceil(window.height / (6 * PixelTheme.scaleFactor))

        Rectangle {
            required property int index

            width: window.width
            height: PixelTheme.scaleFactor
            y: index * (6 * PixelTheme.scaleFactor)

            color: index % 2 === 0 ? "#22000000" : "transparent"
        }
    }

    PixelPanel {
        id: galleryPanel
        anchors.fill: parent
        anchors.margins: 8 * PixelTheme.scaleFactor

        title: "PIXELUI COMPONENT GALLERY"
        showTitleBar: true

        Column {
            id: panelLayout
            anchors.fill: parent
            spacing: PixelTheme.spacing

            Row {
                id: headerRow
                width: parent.width
                spacing: PixelTheme.spacing

                PixelText {
                    width: parent.width - versionBadge.width - statusTag.width - panelLayout.spacing * 2
                    text: "All common components, grouped by scenario"
                    color: PixelTheme.textPrimary
                    elide: Text.ElideRight
                    font.pixelSize: PixelTheme.fontSmall
                }

                PixelBadge {
                    id: versionBadge
                    text: "v0.1"
                    minWidth: 24 * PixelTheme.scaleFactor
                }

                PixelTag {
                    id: statusTag
                    text: "Demo"
                    minWidth: 32 * PixelTheme.scaleFactor
                }
            }

            PixelTabs {
                id: tabs
                width: parent.width
                height: parent.height - headerRow.height - footerRow.height - panelLayout.spacing * 2
                model: ["Input", "Feedback", "Data", "Overlay"]

                Item {
                    anchors.fill: parent

                    Flickable {
                        id: inputFlick
                        anchors.fill: parent
                        clip: true
                        contentWidth: width
                        contentHeight: inputColumn.implicitHeight
                        boundsBehavior: Flickable.StopAtBounds

                        Column {
                            id: inputColumn
                            width: inputFlick.width
                            spacing: PixelTheme.spacing

                            PixelText {
                                text: "Form controls"
                                color: PixelTheme.textAccent
                                font.pixelSize: PixelTheme.fontSmall
                            }

                            Row {
                                width: parent.width
                                spacing: PixelTheme.spacing

                                PixelInput {
                                    id: commandInput
                                    width: parent.width - applyButton.width - parent.spacing
                                    placeholderText: "Type command"
                                    text: "scan sector"
                                }

                                PixelButton {
                                    id: applyButton
                                    text: "Apply"
                                    onClicked: window.setLog("Input: " + commandInput.text)
                                }
                            }

                            PixelTextArea {
                                id: notesArea
                                width: parent.width
                                height: 48 * PixelTheme.scaleFactor
                                placeholderText: "Write mission notes"
                                text: "Main reactor stable."
                            }

                            Row {
                                width: parent.width
                                spacing: 10 * PixelTheme.scaleFactor

                                PixelCheckbox {
                                    id: telemetryCheck
                                    text: "Telemetry"
                                    checked: true
                                    onToggled: (checked) => window.setLog("Telemetry: " + (checked ? "ON" : "OFF"))
                                }

                                PixelSwitch {
                                    id: shieldSwitch
                                    text: "Shield"
                                    checked: true
                                    onToggled: (checked) => window.setLog("Shield: " + (checked ? "ON" : "OFF"))
                                }
                            }

                            Row {
                                spacing: 10 * PixelTheme.scaleFactor

                                PixelRadio {
                                    id: modeSafe
                                    text: "Safe"
                                    groupName: "mode"
                                    checked: true
                                }

                                PixelRadio {
                                    id: modeCombat
                                    text: "Combat"
                                    groupName: "mode"
                                }

                                PixelRadio {
                                    id: modeStealth
                                    text: "Stealth"
                                    groupName: "mode"
                                }
                            }

                            Row {
                                width: parent.width
                                spacing: PixelTheme.spacing

                                PixelSlider {
                                    id: powerSlider
                                    width: parent.width - sliderValueText.width - parent.spacing
                                    from: 0
                                    to: 100
                                    value: 42
                                    stepSize: 1
                                    onMoved: (value) => {
                                        window.setLog("Power: " + Math.round(value) + "%")
                                    }
                                }

                                PixelText {
                                    id: sliderValueText
                                    text: Math.round(powerSlider.value) + "%"
                                    color: PixelTheme.textPrimary
                                    font.pixelSize: PixelTheme.fontSmall
                                }
                            }

                            PixelProgressBar {
                                id: energyProgress
                                width: parent.width
                                from: 0
                                to: 100
                                value: powerSlider.value
                                showValueText: true
                            }

                            Row {
                                width: parent.width
                                spacing: PixelTheme.spacing

                                PixelSelect {
                                    id: shipSelect
                                    width: (parent.width - parent.spacing) / 2
                                    model: ["Falcon", "Ranger", "Nomad", "Valkyrie"]
                                    onActivated: (_, text) => window.setLog("Ship: " + text)
                                }

                                PixelDropdown {
                                    id: routeDropdown
                                    width: (parent.width - parent.spacing) / 2
                                    model: ["Route A", "Route B", "Route C"]
                                    onActivated: (_, text) => window.setLog("Route: " + text)
                                }
                            }
                        }
                    }
                }

                Item {
                    anchors.fill: parent

                    Flickable {
                        id: feedbackFlick
                        anchors.fill: parent
                        clip: true
                        contentWidth: width
                        contentHeight: feedbackColumn.implicitHeight
                        boundsBehavior: Flickable.StopAtBounds

                        Column {
                            id: feedbackColumn
                            width: feedbackFlick.width
                            spacing: PixelTheme.spacing

                            PixelText {
                                text: "Status and feedback"
                                color: PixelTheme.textAccent
                                font.pixelSize: PixelTheme.fontSmall
                            }

                            Row {
                                spacing: PixelTheme.spacing

                                PixelButton {
                                    text: "Show Toast"
                                    onClicked: toast.show("Task saved", 1400)
                                }

                                PixelButton {
                                    text: "Show Notice"
                                    onClicked: notification.show("Incoming signal", 1800)
                                }

                                PixelButton {
                                    text: "Disabled"
                                    enabled: false
                                }
                            }

                            PixelProgressBar {
                                width: parent.width
                                from: 0
                                to: 100
                                value: powerSlider.value
                                showValueText: true
                            }

                            Row {
                                spacing: PixelTheme.spacing

                                PixelSpinner {
                                    running: true
                                }

                                PixelLoading {
                                    text: "Syncing assets"
                                    running: true
                                }
                            }

                            Row {
                                spacing: PixelTheme.spacing

                                PixelBadge {
                                    text: "ALPHA"
                                }

                                PixelTag {
                                    text: "HOT"
                                }

                                PixelTooltip {
                                    text: "Tooltip component"
                                }
                            }
                        }
                    }
                }

                Item {
                    anchors.fill: parent

                    Flickable {
                        id: dataFlick
                        anchors.fill: parent
                        clip: true
                        contentWidth: width
                        contentHeight: dataColumn.implicitHeight
                        boundsBehavior: Flickable.StopAtBounds

                        Column {
                            id: dataColumn
                            width: dataFlick.width
                            spacing: PixelTheme.spacing

                            PixelText {
                                text: "List and scrolling"
                                color: PixelTheme.textAccent
                                font.pixelSize: PixelTheme.fontSmall
                            }

                            Row {
                                width: parent.width
                                spacing: PixelTheme.spacing

                                PixelList {
                                    id: missionList
                                    width: parent.width * 0.62
                                    height: 72 * PixelTheme.scaleFactor
                                    model: ["Engine check", "Fuel report", "Map update", "Deploy probe", "Return to base"]
                                    onActivated: (_, text) => window.setLog("Selected: " + text)
                                }

                                Column {
                                    width: parent.width - missionList.width - parent.spacing
                                    spacing: PixelTheme.spacing

                                    PixelListItem {
                                        id: singleItem
                                        width: parent.width
                                        text: "Standalone item"
                                        onClicked: {
                                            selected = !selected
                                            window.setLog("ListItem toggled")
                                        }
                                    }

                                    PixelBadge {
                                        text: "List size " + missionList.count
                                    }
                                }
                            }

                            PixelText {
                                text: "ScrollBar"
                                color: PixelTheme.textPrimary
                                font.pixelSize: PixelTheme.fontSmall
                            }

                            Row {
                                width: parent.width
                                spacing: PixelTheme.spacing

                                Column {
                                    width: parent.width - vBar.width - parent.spacing
                                    spacing: PixelTheme.spacing

                                    PixelScrollBar {
                                        id: hBar
                                        width: parent.width
                                        vertical: false
                                        size: 0.35
                                        position: 0.45
                                        onMoved: (position) => window.setLog("Horizontal scroll: " + Math.round(position * 100) + "%")
                                    }

                                    Rectangle {
                                        id: viewportTrack
                                        width: parent.width
                                        height: 16 * PixelTheme.scaleFactor
                                        color: PixelTheme.bgMid
                                        border.width: PixelTheme.scaleFactor
                                        border.color: PixelTheme.borderDark
                                        antialiasing: false

                                        Rectangle {
                                            id: viewportDot
                                            width: 12 * PixelTheme.scaleFactor
                                            height: parent.height
                                            x: Math.round(hBar.position * (viewportTrack.width - width))
                                            color: PixelTheme.success
                                            border.width: PixelTheme.scaleFactor
                                            border.color: PixelTheme.borderLight
                                            antialiasing: false
                                        }
                                    }
                                }

                                PixelScrollBar {
                                    id: vBar
                                    vertical: true
                                    height: 40 * PixelTheme.scaleFactor
                                    size: 0.4
                                    position: 0.3
                                    onMoved: (position) => window.setLog("Vertical scroll: " + Math.round(position * 100) + "%")
                                }
                            }
                        }
                    }
                }

                Item {
                    anchors.fill: parent

                    Column {
                        width: parent.width
                        spacing: PixelTheme.spacing

                        PixelText {
                            text: "Dialog and modal"
                            color: PixelTheme.textAccent
                            font.pixelSize: PixelTheme.fontSmall
                        }

                        Row {
                            spacing: PixelTheme.spacing

                            PixelButton {
                                text: "Open Dialog"
                                onClicked: {
                                    infoDialog.message = "Current ship: " + shipSelect.currentText
                                    infoDialog.open = true
                                }
                            }

                            PixelButton {
                                text: "Open Modal"
                                onClicked: {
                                    confirmModal.message = "Run emergency action?"
                                    confirmModal.open = true
                                }
                            }
                        }

                        Row {
                            spacing: PixelTheme.spacing

                            PixelButton {
                                text: "Toast"
                                onClicked: toast.show("Overlay tab toast", 1300)
                            }

                            PixelButton {
                                text: "Notification"
                                onClicked: notification.show("Overlay notice", 1800)
                            }
                        }

                        PixelText {
                            width: parent.width
                            text: "Use these buttons to test PixelDialog, PixelModal, PixelToast and PixelNotification."
                            color: PixelTheme.textPrimary
                            wrapMode: Text.Wrap
                            font.pixelSize: PixelTheme.fontSmall
                        }
                    }
                }
            }

            Row {
                id: footerRow
                width: parent.width
                spacing: PixelTheme.spacing

                PixelText {
                    width: parent.width
                    text: "Log: " + window.demoLog
                    color: PixelTheme.textPrimary
                    elide: Text.ElideRight
                    font.pixelSize: PixelTheme.fontSmall
                }
            }
        }
    }

    PixelToast {
        id: toast
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 6 * PixelTheme.scaleFactor

        z: 4000
        text: "Toast"
    }

    PixelNotification {
        id: notification
        anchors.right: parent.right
        anchors.top: parent.top
        anchors.rightMargin: 6 * PixelTheme.scaleFactor
        anchors.topMargin: 6 * PixelTheme.scaleFactor

        z: 4000
        text: "Notification"
        backgroundColor: PixelTheme.warning
        textColor: PixelTheme.bgDark
        duration: 2000
    }

    PixelDialog {
        id: infoDialog
        title: "INFO"
        acceptText: "Close"
        showRejectButton: false
        modal: false
        dialogWidth: 180 * PixelTheme.scaleFactor

        onAccepted: window.setLog("Dialog closed")
    }

    PixelModal {
        id: confirmModal
        title: "CONFIRM"
        acceptText: "Confirm"
        rejectText: "Cancel"
        showRejectButton: true
        closeOnOverlayPress: true
        dialogWidth: 200 * PixelTheme.scaleFactor

        onAccepted: window.setLog("Modal accepted")
        onRejected: window.setLog("Modal rejected")
    }
}
