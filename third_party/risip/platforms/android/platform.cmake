set(CMAKE_SYSTEM_NAME Android)
set(CMAKE_ANDROID_PLATFORM android-21)
set(CMAKE_ANDROID_ABI arm64-v8a)
set(CMAKE_ANDROID_ARCH aarch64-linux-android)

set(RISIP_PJSIP_INCLUDE_DIRS
    ${CMAKE_CURRENT_LIST_DIR}/pjsip/include
)

set(PJSIP_LIB_DIR ${CMAKE_CURRENT_LIST_DIR}/pjsip/staticlibs)

set(RISIP_PJSIP_LIBRARIES
    ${PJSIP_LIB_DIR}/libpj-armv7-unknown-linux-android.a
    ${PJSIP_LIB_DIR}/libpjlib-util-armv7-unknown-linux-android.a
    ${PJSIP_LIB_DIR}/libpjmedia-armv7-unknown-linux-android.a
    ${PJSIP_LIB_DIR}/libpjmedia-codec-armv7-unknown-linux-android.a
    ${PJSIP_LIB_DIR}/libpjmedia-audiodev-armv7-unknown-linux-android.a
    ${PJSIP_LIB_DIR}/libpjmedia-videodev-armv7-unknown-linux-android.a
    ${PJSIP_LIB_DIR}/libpjnath-armv7-unknown-linux-android.a
    ${PJSIP_LIB_DIR}/libpjsip-armv7-unknown-linux-android.a
    ${PJSIP_LIB_DIR}/libpjsip-ua-armv7-unknown-linux-android.a
    ${PJSIP_LIB_DIR}/libpjsip-simple-armv7-unknown-linux-android.a
    ${PJSIP_LIB_DIR}/libpjsua-armv7-unknown-linux-android.a
    ${PJSIP_LIB_DIR}/libpjsua2-armv7-unknown-linux-android.a
    ${PJSIP_LIB_DIR}/libresample-armv7-unknown-linux-android.a
    ${PJSIP_LIB_DIR}/libspeex-armv7-unknown-linux-android.a
    ${PJSIP_LIB_DIR}/libsrtp-armv7-unknown-linux-android.a
    ${PJSIP_LIB_DIR}/libg7221codec-armv7-unknown-linux-android.a
    ${PJSIP_LIB_DIR}/libilbccodec-armv7-unknown-linux-android.a
    ${PJSIP_LIB_DIR}/libgsmcodec-armv7-unknown-linux-android.a
    ${PJSIP_LIB_DIR}/libwebrtc-armv7-unknown-linux-android.a
    ${PJSIP_LIB_DIR}/libyuv-armv7-unknown-linux-android.a
    ${PJSIP_LIB_DIR}/libpjsdp-armv7-unknown-linux-android.a
)

set(RISIP_PLATFORM_LINK_FLAGS "")

# ARM64 PJSIP libraries for Samsung Fold 4 and modern Android devices
set(RISIP_PJSIP_LIBRARIES_ARM64
    ${PJSIP_LIB_DIR}/libpj-arm64-v8a-unknown-linux-android.a
    ${PJSIP_LIB_DIR}/libpjlib-util-arm64-v8a-unknown-linux-android.a
    ${PJSIP_LIB_DIR}/libpjmedia-arm64-v8a-unknown-linux-android.a
    ${PJSIP_LIB_DIR}/libpjmedia-codec-arm64-v8a-unknown-linux-android.a
    ${PJSIP_LIB_DIR}/libpjmedia-audiodev-arm64-v8a-unknown-linux-android.a
    ${PJSIP_LIB_DIR}/libpjmedia-videodev-arm64-v8a-unknown-linux-android.a
    ${PJSIP_LIB_DIR}/libpjnath-arm64-v8a-unknown-linux-android.a
    ${PJSIP_LIB_DIR}/libpjsip-arm64-v8a-unknown-linux-android.a
    ${PJSIP_LIB_DIR}/libpjsip-ua-arm64-v8a-unknown-linux-android.a
    ${PJSIP_LIB_DIR}/libpjsip-simple-arm64-v8a-unknown-linux-android.a
    ${PJSIP_LIB_DIR}/libpjsua-arm64-v8a-unknown-linux-android.a
    ${PJSIP_LIB_DIR}/libpjsua2-arm64-v8a-unknown-linux-android.a
    ${PJSIP_LIB_DIR}/libresample-arm64-v8a-unknown-linux-android.a
    ${PJSIP_LIB_DIR}/libspeex-arm64-v8a-unknown-linux-android.a
    ${PJSIP_LIB_DIR}/libsrtp-arm64-v8a-unknown-linux-android.a
    ${PJSIP_LIB_DIR}/libg7221codec-arm64-v8a-unknown-linux-android.a
    ${PJSIP_LIB_DIR}/libilbccodec-arm64-v8a-unknown-linux-android.a
    ${PJSIP_LIB_DIR}/libgsmcodec-arm64-v8a-unknown-linux-android.a
    ${PJSIP_LIB_DIR}/libwebrtc-arm64-v8a-unknown-linux-android.a
    ${PJSIP_LIB_DIR}/libyuv-arm64-v8a-unknown-linux-android.a
    ${PJSIP_LIB_DIR}/libpjsdp-arm64-v8a-unknown-linux-android.a
)

list(APPEND RISIP_PJSIP_LIBRARIES ${RISIP_PJSIP_LIBRARIES_ARM64})
