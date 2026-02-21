cmake_minimum_required(VERSION 3.21)

project(PixelUI VERSION 0.1.0 LANGUAGES CXX)

find_package(Qt6 6.5 REQUIRED COMPONENTS Qml Quick)

qt_standard_project_setup(REQUIRES 6.5)

qt_add_library(PixelUI STATIC)

# 将 PixelTheme 注册为 QML 单例，供整个组件库统一读取主题配置。
set_source_files_properties(PixelTheme.qml PROPERTIES QT_QML_SINGLETON_TYPE TRUE)

qt_add_qml_module(PixelUI
    URI PixelUI
    VERSION 1.0
    NO_PLUGIN
    QML_FILES
        PixelTheme.qml
        PixelText.qml
        PixelButton.qml
        PixelPanel.qml
        PixelProgressBar.qml
        PixelInput.qml
        PixelTextArea.qml
        PixelCheckbox.qml
        PixelRadio.qml
        PixelSwitch.qml
        PixelSlider.qml
        PixelSelect.qml
        PixelDropdown.qml
        PixelTabs.qml
        PixelDialog.qml
        PixelModal.qml
        PixelTooltip.qml
        PixelToast.qml
        PixelNotification.qml
        PixelBadge.qml
        PixelTag.qml
        PixelList.qml
        PixelListItem.qml
        PixelScrollBar.qml
        PixelSpinner.qml
        PixelLoading.qml
    RESOURCES
        assets/fonts/.gitkeep
        assets/fonts/PressStart2P-Regular.ttf
        assets/images/.gitkeep
        assets/images/button_normal.png
        assets/images/button_pressed.png
        assets/images/button_disabled.png
        assets/images/panel_bg.png
        assets/images/panel_title.png
        assets/images/progress_frame.png
        assets/images/progress_track.png
        assets/images/progress_fill.png
)

target_link_libraries(PixelUI
    PRIVATE
        Qt6::Qml
        Qt6::Quick
)

qt_add_executable(PixelUIDemo
    main.cpp
)

qt_add_qml_module(PixelUIDemo
    URI PixelUIDemo.Demo
    VERSION 1.0
    QML_FILES
        demo/Main.qml
)

target_link_libraries(PixelUIDemo
    PRIVATE
        Qt6::Quick
        PixelUI
)

set_target_properties(PixelUIDemo PROPERTIES
    WIN32_EXECUTABLE TRUE
    MACOSX_BUNDLE TRUE
)

qt_import_qml_plugins(PixelUIDemo)

qt_finalize_executable(PixelUIDemo)
