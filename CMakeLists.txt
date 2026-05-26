cmake_minimum_required(VERSION 3.21)
project(RisipApp VERSION 1.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_AUTOMOC ON)
set(CMAKE_AUTORCC ON)

find_package(Qt6 REQUIRED COMPONENTS Gui Core Qml Quick QuickControls2)
find_package(Qt6 COMPONENTS Core5Compat)  # optional; needed for Qt5Compat.GraphicalEffects QML module

if(ANDROID)
    find_package(Qt6 REQUIRED COMPONENTS Core5Compat)
endif()

# Include risip SDK from third_party directory
add_subdirectory(third_party/risip ${CMAKE_BINARY_DIR}/risip-build)

# Application executable
add_executable(RisipApp
    src/main.cpp
    src/risip_plugin_imports.cpp
    qml.qrc
    # images.qrc # MISSING: images not in repo (optional for prototype)
)

target_link_libraries(RisipApp PRIVATE
    Qt6::Core
    Qt6::Gui
    Qt6::Qml
    Qt6::Quick
    Qt6::QuickControls2
    risipsdk
    risipsdkplugin
    $<TARGET_NAME_IF_EXISTS:Qt6::Core5Compat>
)

if(ANDROID)
    target_link_libraries(RisipApp PRIVATE Qt6::Core5Compat)
    # Android-specific settings
    set_target_properties(RisipApp PROPERTIES
        QT_ANDROID_PACKAGE_SOURCE_DIR "${CMAKE_CURRENT_SOURCE_DIR}/android"
    )
endif()

# Set output directory
qt_import_qml_plugins(RisipApp)

set_target_properties(RisipApp PROPERTIES
    RUNTIME_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}/bin"
)

enable_testing()
add_subdirectory(tests/qml)
