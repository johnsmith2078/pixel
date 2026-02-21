import QtQuick 6.5

Item {
    id: root

    // 数值区间配置：支持任意 from/to/value 组合。
    property real from: 0
    property real to: 100
    property real value: 0

    // 对外暴露文本与样式能力。
    property bool showValueText: false
    property alias valueTextColor: valueLabel.color
    property alias valueTextFont: valueLabel.font
    property string valueText: Math.round(normalizedProgress * 100) + "%"

    property url frameSource: "assets/images/progress_frame.png"
    property url trackSource: "assets/images/progress_track.png"
    property url fillSource: "assets/images/progress_fill.png"

    property int borderSlice: PixelTheme.borderSlice
    property int innerPadding: 1 * PixelTheme.scaleFactor
    property int fillMode: Image.TileHorizontally

    readonly property real normalizedProgress: {
        if (root.to <= root.from) {
            return 0.0
        }
        const ratio = (root.value - root.from) / (root.to - root.from)
        return Math.max(0.0, Math.min(1.0, ratio))
    }

    readonly property int contentLeft: borderSlice + innerPadding
    readonly property int contentTop: borderSlice + innerPadding
    readonly property int contentWidth: Math.max(0, Math.floor(width - (borderSlice + innerPadding) * 2))
    readonly property int contentHeight: Math.max(0, Math.floor(height - (borderSlice + innerPadding) * 2))
    readonly property int fillPixels: Math.round(contentWidth * normalizedProgress)

    implicitWidth: 72 * PixelTheme.scaleFactor
    implicitHeight: 12 * PixelTheme.scaleFactor
    width: implicitWidth
    height: implicitHeight

    BorderImage {
        id: frame
        anchors.fill: parent
        source: root.frameSource

        smooth: false

        border.left: root.borderSlice
        border.right: root.borderSlice
        border.top: root.borderSlice
        border.bottom: root.borderSlice

        horizontalTileMode: BorderImage.Stretch
        verticalTileMode: BorderImage.Stretch
    }

    BorderImage {
        id: track
        anchors.left: parent.left
        anchors.top: parent.top
        anchors.leftMargin: root.contentLeft
        anchors.topMargin: root.contentTop

        width: root.contentWidth
        height: root.contentHeight
        source: root.trackSource

        smooth: false

        border.left: root.innerPadding
        border.right: root.innerPadding
        border.top: root.innerPadding
        border.bottom: root.innerPadding

        horizontalTileMode: BorderImage.Stretch
        verticalTileMode: BorderImage.Stretch
    }

    Item {
        id: fillClip
        x: root.contentLeft
        y: root.contentTop
        width: root.fillPixels
        height: root.contentHeight
        clip: true

        Image {
            id: fillImage
            anchors.fill: parent
            source: root.fillSource

            // 进度填充可选择平铺或拉伸，但都必须禁用平滑以保持像素边缘。
            fillMode: root.fillMode
            smooth: false
            mipmap: false
        }
    }

    PixelText {
        id: valueLabel
        anchors.centerIn: parent
        visible: root.showValueText

        text: root.valueText
        color: PixelTheme.textPrimary
        font.pixelSize: PixelTheme.fontSmall
        renderType: Text.NativeRendering
        antialiasing: false
    }
}
