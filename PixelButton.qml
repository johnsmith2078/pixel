import QtQuick 6.5

Item {
    id: root

    signal clicked()

    // 对外暴露核心可配置属性。
    property alias text: label.text
    property alias font: label.font
    property alias textColor: label.color

    // 三态九宫格贴图；统一使用 qrc 路径，避免硬编码绝对路径。
    property url normalSource: "assets/images/button_normal.png"
    property url pressedSource: "assets/images/button_pressed.png"
    property url disabledSource: "assets/images/button_disabled.png"

    // 所有尺寸采用整数缩放，避免半像素渲染。
    property int paddingHorizontal: 6 * PixelTheme.scaleFactor
    property int paddingVertical: 4 * PixelTheme.scaleFactor
    property int borderSlice: PixelTheme.borderSlice

    // 按下反馈：内容向右下偏移 1 个缩放单位（即 1-2 像素视觉反馈）。
    readonly property int pressOffset: 1 * PixelTheme.scaleFactor
    readonly property bool pressed: mouseArea.pressed && root.enabled

    implicitWidth: Math.ceil(label.implicitWidth + paddingHorizontal * 2 + borderSlice * 2)
    implicitHeight: Math.ceil(label.implicitHeight + paddingVertical * 2 + borderSlice * 2)
    width: implicitWidth
    height: implicitHeight

    BorderImage {
        id: bg
        anchors.fill: parent

        source: !root.enabled
                ? root.disabledSource
                : (root.pressed ? root.pressedSource : root.normalSource)

        // BorderImage 在 Qt6 中不提供 mipmap 属性，这里关闭 smooth 保持像素锐利。
        smooth: false

        border.left: root.borderSlice
        border.right: root.borderSlice
        border.top: root.borderSlice
        border.bottom: root.borderSlice

        horizontalTileMode: BorderImage.Stretch
        verticalTileMode: BorderImage.Stretch
    }

    Item {
        id: content
        anchors.fill: parent

        anchors.leftMargin: root.paddingHorizontal
        anchors.rightMargin: root.paddingHorizontal
        anchors.topMargin: root.paddingVertical
        anchors.bottomMargin: root.paddingVertical

        // 使用变换而非 x/y，避免与 anchors 产生冲突警告。
        transform: Translate {
            x: root.pressed ? root.pressOffset : 0
            y: root.pressed ? root.pressOffset : 0
        }

        PixelText {
            id: label
            anchors.centerIn: parent

            text: "Button"
            color: root.enabled ? PixelTheme.textPrimary : PixelTheme.textDisabled
            font.pixelSize: PixelTheme.fontMedium
            renderType: Text.NativeRendering
        }
    }

    MouseArea {
        id: mouseArea
        anchors.fill: parent
        enabled: root.enabled
        hoverEnabled: false

        onClicked: root.clicked()
    }
}
