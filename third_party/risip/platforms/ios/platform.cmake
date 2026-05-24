set(CMAKE_SYSTEM_NAME iOS)
set(CMAKE_SYSTEM_VERSION 9.0)
set(CMAKE_OSX_DEPLOYMENT_TARGET 9.0)

set(RISIP_PJSIP_INCLUDE_DIRS
    ${CMAKE_CURRENT_LIST_DIR}/pjsip/include
)

set(PJSIP_LIB_DIR ${CMAKE_CURRENT_LIST_DIR}/pjsip/staticlibs)

set(RISIP_PJSIP_LIBRARIES
    ${PJSIP_LIB_DIR}/libpj-arm64-apple-darwin_ios.a
    ${PJSIP_LIB_DIR}/libpjlib-util-arm64-apple-darwin_ios.a
    ${PJSIP_LIB_DIR}/libpjmedia-arm64-apple-darwin_ios.a
    ${PJSIP_LIB_DIR}/libpjmedia-codec-arm64-apple-darwin_ios.a
    ${PJSIP_LIB_DIR}/libpjmedia-audiodev-arm64-apple-darwin_ios.a
    ${PJSIP_LIB_DIR}/libpjmedia-videodev-arm64-apple-darwin_ios.a
    ${PJSIP_LIB_DIR}/libpjnath-arm64-apple-darwin_ios.a
    ${PJSIP_LIB_DIR}/libpjsip-arm64-apple-darwin_ios.a
    ${PJSIP_LIB_DIR}/libpjsip-ua-arm64-apple-darwin_ios.a
    ${PJSIP_LIB_DIR}/libpjsip-simple-arm64-apple-darwin_ios.a
    ${PJSIP_LIB_DIR}/libpjsua-arm64-apple-darwin_ios.a
    ${PJSIP_LIB_DIR}/libpjsua2-arm64-apple-darwin_ios.a
    ${PJSIP_LIB_DIR}/libresample-arm64-apple-darwin_ios.a
    ${PJSIP_LIB_DIR}/libspeex-arm64-apple-darwin_ios.a
    ${PJSIP_LIB_DIR}/libsrtp-arm64-apple-darwin_ios.a
    ${PJSIP_LIB_DIR}/libg7221codec-arm64-apple-darwin_ios.a
    ${PJSIP_LIB_DIR}/libilbccodec-arm64-apple-darwin_ios.a
    ${PJSIP_LIB_DIR}/libgsmcodec-arm64-apple-darwin_ios.a
    ${PJSIP_LIB_DIR}/libwebrtc-arm64-apple-darwin_ios.a
    ${PJSIP_LIB_DIR}/libyuv-arm64-apple-darwin_ios.a
)

set(RISIP_PLATFORM_LINK_FLAGS
    -framework CoreFoundation
    -framework CFNetwork
    -framework Contacts
    -framework AVFoundation
)
