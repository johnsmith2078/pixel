pragma Singleton

import QtQuick 6.5

QtObject {
    id: theme

    // 像素风格核心：所有尺寸统一基于整数倍缩放，避免出现半像素导致发虚。
    readonly property int scaleFactor: 2
    readonly property int unit: 8 * scaleFactor

    // 字体设置：在基础文本组件中通过 FontLoader 加载外部像素字体。
    readonly property string fontFamily: "Press Start 2P"
    readonly property url fontSource: "assets/fonts/PressStart2P-Regular.ttf"

    // 复古 16-bit 风格调色盘（深底 + 高对比描边 + 明亮前景）。
    readonly property color bgDark: "#1A1C2C"
    readonly property color bgMid: "#3A4466"
    readonly property color panelFill: "#2A2F4A"

    readonly property color borderDark: "#0D0F1A"
    readonly property color borderLight: "#7C90C4"

    readonly property color textPrimary: "#F4F4F4"
    readonly property color textAccent: "#FFE66D"
    readonly property color textDisabled: "#9AA0B8"

    readonly property color success: "#63C74D"
    readonly property color warning: "#FFCD75"
    readonly property color danger: "#E86A73"

    // 统一字号：全部使用整数像素字号，保持栅格对齐与锐利边缘。
    readonly property int fontSmall: 6 * scaleFactor
    readonly property int fontMedium: 8 * scaleFactor
    readonly property int fontLarge: 10 * scaleFactor

    // 统一内边距与九宫格边距基准（后续组件直接复用）。
    readonly property int spacing: 4 * scaleFactor
    readonly property int borderSlice: 3 * scaleFactor
}
