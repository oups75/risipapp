set(CMAKE_OSX_DEPLOYMENT_TARGET 10.13)

set(RISIP_PJSIP_INCLUDE_DIRS
    ${CMAKE_CURRENT_LIST_DIR}/pjsip/include
)

set(PJSIP_LIB_DIR ${CMAKE_CURRENT_LIST_DIR}/pjsip/staticlibs)

set(RISIP_PJSIP_LIBRARIES
    ${PJSIP_LIB_DIR}/libpj-x86_64-apple-darwin17.2.0.a
    ${PJSIP_LIB_DIR}/libpjlib-util-x86_64-apple-darwin17.2.0.a
    ${PJSIP_LIB_DIR}/libpjmedia-x86_64-apple-darwin17.2.0.a
    ${PJSIP_LIB_DIR}/libpjmedia-codec-x86_64-apple-darwin17.2.0.a
    ${PJSIP_LIB_DIR}/libpjmedia-audiodev-x86_64-apple-darwin17.2.0.a
    ${PJSIP_LIB_DIR}/libpjmedia-videodev-x86_64-apple-darwin17.2.0.a
    ${PJSIP_LIB_DIR}/libpjnath-x86_64-apple-darwin17.2.0.a
    ${PJSIP_LIB_DIR}/libpjsip-x86_64-apple-darwin17.2.0.a
    ${PJSIP_LIB_DIR}/libpjsip-ua-x86_64-apple-darwin17.2.0.a
    ${PJSIP_LIB_DIR}/libpjsip-simple-x86_64-apple-darwin17.2.0.a
    ${PJSIP_LIB_DIR}/libpjsua-x86_64-apple-darwin17.2.0.a
    ${PJSIP_LIB_DIR}/libpjsua2-x86_64-apple-darwin17.2.0.a
    ${PJSIP_LIB_DIR}/libresample-x86_64-apple-darwin17.2.0.a
    ${PJSIP_LIB_DIR}/libspeex-x86_64-apple-darwin17.2.0.a
    ${PJSIP_LIB_DIR}/libsrtp-x86_64-apple-darwin17.2.0.a
    ${PJSIP_LIB_DIR}/libg7221codec-x86_64-apple-darwin17.2.0.a
    ${PJSIP_LIB_DIR}/libilbccodec-x86_64-apple-darwin17.2.0.a
    ${PJSIP_LIB_DIR}/libgsmcodec-x86_64-apple-darwin17.2.0.a
    ${PJSIP_LIB_DIR}/libwebrtc-x86_64-apple-darwin17.2.0.a
    ${PJSIP_LIB_DIR}/libyuv-x86_64-apple-darwin17.2.0.a
)

set(RISIP_PLATFORM_LINK_FLAGS
    -framework CoreAudio
    -framework AudioToolbox
    -framework AudioUnit
)
