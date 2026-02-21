# PixelUI

Qt 6.x 像素风 QML 组件库示例，包含：

- `PixelTheme.qml`
- `PixelText.qml`
- `PixelButton.qml`
- `PixelPanel.qml`
- `PixelProgressBar.qml`
- 最小可运行示例：`PixelUIDemo` (`main.cpp` + `demo/Main.qml`)

## 构建与运行

```bash
cmake -S . -B build
cmake --build build
./build/PixelUIDemo
```

在 Windows 下可执行文件通常位于：

```bash
build/Debug/PixelUIDemo.exe
```

## 像素字体

默认字体路径在 `PixelTheme.qml`：

- `assets/fonts/PressStart2P-Regular.ttf`

当前仓库内放置了一个可运行占位字体（非像素字体），便于示例开箱启动。
将你的像素字体 `ttf` 覆盖到同名路径后，`PixelText` 会自动加载并生效。
