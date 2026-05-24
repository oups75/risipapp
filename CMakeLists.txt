cmake_minimum_required(VERSION 3.21)
project(RisipApp VERSION 1.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_AUTOMOC ON)
set(CMAKE_AUTORCC ON)

find_package(Qt6 REQUIRED COMPONENTS Gui Core Qml Quick QuickControls2)
find_package(ALSA REQUIRED)

if(ANDROID)
    find_package(Qt6 REQUIRED COMPONENTS Core5Compat)
endif()

# Include risip SDK from third_party directory
add_subdirectory(third_party/risip ${CMAKE_BINARY_DIR}/risip-build)

# Set up PJSIP libraries (matching risipsdk_obj's configuration)
set(PJSIP_LIB_DIR ${CMAKE_CURRENT_SOURCE_DIR}/third_party/risip/platforms/linux/pjsip/staticlibs)
set(PJSIP_LIBS
    ${PJSIP_LIB_DIR}/libpjsua2-x86_64-unknown-linux-gnu.a
    ${PJSIP_LIB_DIR}/libpjsua-x86_64-unknown-linux-gnu.a
    ${PJSIP_LIB_DIR}/libpjsip-simple-x86_64-unknown-linux-gnu.a
    ${PJSIP_LIB_DIR}/libpjsip-ua-x86_64-unknown-linux-gnu.a
    ${PJSIP_LIB_DIR}/libpjsip-x86_64-unknown-linux-gnu.a
    ${PJSIP_LIB_DIR}/libpjnath-x86_64-unknown-linux-gnu.a
    ${PJSIP_LIB_DIR}/libpjmedia-videodev-x86_64-unknown-linux-gnu.a
    ${PJSIP_LIB_DIR}/libpjmedia-audiodev-x86_64-unknown-linux-gnu.a
    ${PJSIP_LIB_DIR}/libpjmedia-codec-x86_64-unknown-linux-gnu.a
    ${PJSIP_LIB_DIR}/libpjmedia-x86_64-unknown-linux-gnu.a
    ${PJSIP_LIB_DIR}/libpjlib-util-x86_64-unknown-linux-gnu.a
    ${PJSIP_LIB_DIR}/libpj-x86_64-unknown-linux-gnu.a
    ${PJSIP_LIB_DIR}/libresample-x86_64-unknown-linux-gnu.a
    ${PJSIP_LIB_DIR}/libspeex-x86_64-unknown-linux-gnu.a
    ${PJSIP_LIB_DIR}/libsrtp-x86_64-unknown-linux-gnu.a
    ${PJSIP_LIB_DIR}/libg7221codec-x86_64-unknown-linux-gnu.a
    ${PJSIP_LIB_DIR}/libilbccodec-x86_64-unknown-linux-gnu.a
    ${PJSIP_LIB_DIR}/libgsmcodec-x86_64-unknown-linux-gnu.a
    ${PJSIP_LIB_DIR}/libyuv-x86_64-unknown-linux-gnu.a
)

# Application executable
add_executable(RisipApp
    src/main.cpp
    qml.qrc
    # images.qrc # MISSING: images not in repo (optional for prototype)
)

target_link_libraries(RisipApp PRIVATE
    Qt6::Core
    Qt6::Gui
    Qt6::Qml
    Qt6::Quick
    Qt6::QuickControls2
    Qt6::Network
    risipsdk_obj
    ${PJSIP_LIBS}
    ALSA::ALSA
)

if(ANDROID)
    target_link_libraries(RisipApp PRIVATE Qt6::Core5Compat)
    # Android-specific settings
    set_target_properties(RisipApp PROPERTIES
        QT_ANDROID_PACKAGE_SOURCE_DIR "${CMAKE_CURRENT_SOURCE_DIR}/android"
    )
endif()

# Set output directory
set_target_properties(RisipApp PROPERTIES
    RUNTIME_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}/bin"
)
