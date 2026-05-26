set(CMAKE_SYSTEM_NAME Android)
set(CMAKE_ANDROID_PLATFORM android-28)
set(CMAKE_ANDROID_ABI arm64-v8a)
set(CMAKE_ANDROID_ARCH aarch64-linux-android)

set(RISIP_PJSIP_INCLUDE_DIRS
    ${CMAKE_CURRENT_LIST_DIR}/pjsip/include
)

set(PJSIP_LIB_DIR ${CMAKE_CURRENT_LIST_DIR}/pjsip/staticlibs)

# PJSIP 2.14 arm64-v8a (libyuv folded into libpjmedia in 2.14)
set(RISIP_PJSIP_LIBRARIES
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
    ${PJSIP_LIB_DIR}/libpjsdp-arm64-v8a-unknown-linux-android.a
)

# PJSIP 2.14 uses Android NdkMediaCodec — requires mediandk and log
set(RISIP_PLATFORM_LINK_FLAGS mediandk log)
