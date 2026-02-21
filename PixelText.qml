import QtQuick 6.5

Item {
    id: root

    // 对外暴露常用 Text 属性，保持组件内部封装同时具备可定制性。
    property alias text: label.text
    property alias color: label.color
    property alias horizontalAlignment: label.horizontalAlignment
    property alias verticalAlignment: label.verticalAlignment
    property alias elide: label.elide
    property alias wrapMode: label.wrapMode
    property alias font: label.font
    property alias renderType: label.renderType
    property alias maximumLineCount: label.maximumLineCount
    property alias antialiasing: label.antialiasing

    // 支持外部覆盖字体资源路径；默认走全局主题定义。
    property url fontSource: PixelTheme.fontSource

    implicitWidth: Math.ceil(label.implicitWidth)
    implicitHeight: Math.ceil(label.implicitHeight)
    width: implicitWidth
    height: implicitHeight

    FontLoader {
        id: fontLoader
        source: root.fontSource
    }

    Text {
        id: label
        anchors.fill: parent

        text: ""
        textFormat: Text.PlainText
        color: PixelTheme.textPrimary

        horizontalAlignment: Text.AlignLeft
        verticalAlignment: Text.AlignVCenter
        elide: Text.ElideNone
        wrapMode: Text.NoWrap

        // 像素字体需关闭字距微调并使用原生渲染，避免边缘被平滑处理。
        font.family: fontLoader.status === FontLoader.Ready ? fontLoader.name : PixelTheme.fontFamily
        font.pixelSize: PixelTheme.fontMedium
        font.kerning: false
        font.hintingPreference: Font.PreferNoHinting

        // Qt6 下优先使用 NativeRendering，以获得更锐利的点阵文字效果。
        renderType: Text.NativeRendering
        antialiasing: false
    }
}
