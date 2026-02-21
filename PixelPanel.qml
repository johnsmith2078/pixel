import QtQuick 6.5

Item {
    id: root

    // 默认属性：允许直接将子组件写在 PixelPanel 内部。
    default property alias contentData: contentContainer.data

    // 对外暴露标题与内容区常用配置。
    property alias title: titleText.text
    property alias titleColor: titleText.color
    property alias titleFont: titleText.font
    property alias contentItem: contentContainer
    property alias clipContent: contentViewport.clip

    property bool showTitleBar: true

    // 统一使用 qrc 资源路径，避免绝对路径依赖。
    property url backgroundSource: "assets/images/panel_bg.png"
    property url titleBarSource: "assets/images/panel_title.png"

    // 全部尺寸都基于整数缩放，确保像素栅格对齐。
    property int borderSlice: PixelTheme.borderSlice
    property int padding: 4 * PixelTheme.scaleFactor
    property int titlePaddingHorizontal: 4 * PixelTheme.scaleFactor
    property int titleBarHeight: 12 * PixelTheme.scaleFactor

    readonly property int _contentWidth: Math.ceil(contentContainer.childrenRect.width)
    readonly property int _contentHeight: Math.ceil(contentContainer.childrenRect.height)
    readonly property int _titleWidth: Math.ceil(titleText.implicitWidth + titlePaddingHorizontal * 2)

    implicitWidth: Math.max(
        _contentWidth + (padding + borderSlice) * 2,
        _titleWidth + borderSlice * 2,
        48 * PixelTheme.scaleFactor
    )
    implicitHeight: (showTitleBar ? titleBarHeight : 0)
                    + _contentHeight
                    + (padding + borderSlice) * 2

    width: implicitWidth
    height: implicitHeight

    BorderImage {
        id: panelBg
        anchors.fill: parent

        source: root.backgroundSource

        // BorderImage 在 Qt6 中不提供 mipmap 属性，这里关闭 smooth 保持像素锐利。
        smooth: false

        border.left: root.borderSlice
        border.right: root.borderSlice
        border.top: root.borderSlice
        border.bottom: root.borderSlice

        horizontalTileMode: BorderImage.Stretch
        verticalTileMode: BorderImage.Stretch
    }

    BorderImage {
        id: titleBarBg
        visible: root.showTitleBar

        anchors.left: parent.left
        anchors.right: parent.right
        anchors.top: parent.top
        anchors.leftMargin: root.borderSlice
        anchors.rightMargin: root.borderSlice
        anchors.topMargin: root.borderSlice

        height: root.titleBarHeight
        source: root.titleBarSource

        smooth: false

        border.left: root.borderSlice
        border.right: root.borderSlice
        border.top: root.borderSlice
        border.bottom: root.borderSlice

        horizontalTileMode: BorderImage.Stretch
        verticalTileMode: BorderImage.Stretch

        PixelText {
            id: titleText
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.verticalCenter: parent.verticalCenter
            anchors.leftMargin: root.titlePaddingHorizontal
            anchors.rightMargin: root.titlePaddingHorizontal

            text: "Panel"
            color: PixelTheme.textAccent
            horizontalAlignment: Text.AlignLeft
            font.pixelSize: PixelTheme.fontSmall
            renderType: Text.NativeRendering
            antialiasing: false
        }
    }

    Item {
        id: contentViewport

        anchors.left: parent.left
        anchors.right: parent.right
        anchors.top: parent.top
        anchors.bottom: parent.bottom

        anchors.leftMargin: root.borderSlice + root.padding
        anchors.rightMargin: root.borderSlice + root.padding
        anchors.bottomMargin: root.borderSlice + root.padding
        anchors.topMargin: root.borderSlice + root.padding + (root.showTitleBar ? root.titleBarHeight : 0)

        // 内容裁剪可避免子项绘制越界，且不引入额外抗锯齿开销。
        clip: true

        Item {
            id: contentContainer
            anchors.fill: parent
        }
    }
}
