set(RISIP_PJSIP_INCLUDE_DIRS
    ${CMAKE_CURRENT_LIST_DIR}/pjsip/include
)

set(RISIP_PJSIP_LIBRARY_DIR
    ${CMAKE_CURRENT_LIST_DIR}/pjsip/staticlibs
)

# Link order matters for static libs: highest-level first, base library last
set(RISIP_PJSIP_LIBRARIES
    "${RISIP_PJSIP_LIBRARY_DIR}/libpjsua2-x86_64-unknown-linux-gnu.a"
    "${RISIP_PJSIP_LIBRARY_DIR}/libpjsua-x86_64-unknown-linux-gnu.a"
    "${RISIP_PJSIP_LIBRARY_DIR}/libpjsip-simple-x86_64-unknown-linux-gnu.a"
    "${RISIP_PJSIP_LIBRARY_DIR}/libpjsip-ua-x86_64-unknown-linux-gnu.a"
    "${RISIP_PJSIP_LIBRARY_DIR}/libpjsip-x86_64-unknown-linux-gnu.a"
    "${RISIP_PJSIP_LIBRARY_DIR}/libpjnath-x86_64-unknown-linux-gnu.a"
    "${RISIP_PJSIP_LIBRARY_DIR}/libpjmedia-videodev-x86_64-unknown-linux-gnu.a"
    "${RISIP_PJSIP_LIBRARY_DIR}/libpjmedia-audiodev-x86_64-unknown-linux-gnu.a"
    "${RISIP_PJSIP_LIBRARY_DIR}/libpjmedia-codec-x86_64-unknown-linux-gnu.a"
    "${RISIP_PJSIP_LIBRARY_DIR}/libpjmedia-x86_64-unknown-linux-gnu.a"
    "${RISIP_PJSIP_LIBRARY_DIR}/libg7221codec-x86_64-unknown-linux-gnu.a"
    "${RISIP_PJSIP_LIBRARY_DIR}/libgsmcodec-x86_64-unknown-linux-gnu.a"
    "${RISIP_PJSIP_LIBRARY_DIR}/libilbccodec-x86_64-unknown-linux-gnu.a"
    "${RISIP_PJSIP_LIBRARY_DIR}/libresample-x86_64-unknown-linux-gnu.a"
    "${RISIP_PJSIP_LIBRARY_DIR}/libspeex-x86_64-unknown-linux-gnu.a"
    "${RISIP_PJSIP_LIBRARY_DIR}/libsrtp-x86_64-unknown-linux-gnu.a"
    "${RISIP_PJSIP_LIBRARY_DIR}/libyuv-x86_64-unknown-linux-gnu.a"
    "${RISIP_PJSIP_LIBRARY_DIR}/libpjlib-util-x86_64-unknown-linux-gnu.a"
    "${RISIP_PJSIP_LIBRARY_DIR}/libpj-x86_64-unknown-linux-gnu.a"
)

find_package(ALSA REQUIRED)
set(RISIP_PLATFORM_LINK_FLAGS ALSA::ALSA uuid)
