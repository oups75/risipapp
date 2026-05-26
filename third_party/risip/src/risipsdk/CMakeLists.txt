if(ANDROID)
    include(${RISIP_SOURCE_DIR}/platforms/android/platform.cmake)
elseif(IOS)
    include(${RISIP_SOURCE_DIR}/platforms/ios/platform.cmake)
elseif(CMAKE_SYSTEM_NAME STREQUAL "Darwin")
    include(${RISIP_SOURCE_DIR}/platforms/macos/platform.cmake)
elseif(CMAKE_SYSTEM_NAME STREQUAL "Linux")
    include(${RISIP_SOURCE_DIR}/platforms/linux/platform.cmake)
elseif(WIN32)
    include(${RISIP_SOURCE_DIR}/platforms/win/platform.cmake)
endif()

set(RISIPSDK_SOURCES
    risip.cpp risipaccount.cpp risipcall.cpp risipbuddy.cpp risipmedia.cpp
    risipendpoint.cpp risipmessage.cpp risipaccountconfiguration.cpp
    risipcallmanager.cpp risipcontactmanager.cpp models/risipmodels.cpp
    risipphonecontact.cpp risipglobals.cpp risipcontactimageprovider.cpp
    risipcountryflagimageprovider.cpp risipratemanager.cpp
    pjsipwrapper/pjsipaccount.cpp pjsipwrapper/pjsipcall.cpp
    pjsipwrapper/pjsipbuddy.cpp pjsipwrapper/pjsipendpoint.cpp
    risipphonenumber.cpp models/risipabstractbuddymodel.cpp
    models/risipcallhistorymodel.cpp models/risipphonecontactsmodel.cpp
    models/risipcountryratesmodel.cpp models/risipphonenumbersmodel.cpp
    models/risipaccountlistmodel.cpp
    ittsprovider.cpp isttprovider.cpp
)

if(ANDROID)
    list(APPEND RISIPSDK_SOURCES
        android/risipandroidcontactaccessmanager.cpp
        android/androidttsprovider.cpp
        android/androidstpprovider.cpp
    )
endif()

if(IOS)
    list(APPEND RISIPSDK_SOURCES ios/risipioscontactaccessmanager.mm)
    set_source_files_properties(ios/risipioscontactaccessmanager.mm PROPERTIES LANGUAGE OBJCXX)
endif()

set(RISIPSDK_HEADERS
    ${CMAKE_CURRENT_SOURCE_DIR}/headers/risip.h
    ${CMAKE_CURRENT_SOURCE_DIR}/headers/risipaccount.h
    ${CMAKE_CURRENT_SOURCE_DIR}/headers/risipaccountconfiguration.h
    ${CMAKE_CURRENT_SOURCE_DIR}/headers/risipbuddy.h
    ${CMAKE_CURRENT_SOURCE_DIR}/headers/risipcall.h
    ${CMAKE_CURRENT_SOURCE_DIR}/headers/risipcallmanager.h
    ${CMAKE_CURRENT_SOURCE_DIR}/headers/risipcontactmanager.h
    ${CMAKE_CURRENT_SOURCE_DIR}/headers/risipendpoint.h
    ${CMAKE_CURRENT_SOURCE_DIR}/headers/risipglobals.h
    ${CMAKE_CURRENT_SOURCE_DIR}/headers/risipmedia.h
    ${CMAKE_CURRENT_SOURCE_DIR}/headers/risipmessage.h
    ${CMAKE_CURRENT_SOURCE_DIR}/headers/risipphonecontact.h
    ${CMAKE_CURRENT_SOURCE_DIR}/headers/risipphonenumber.h
    ${CMAKE_CURRENT_SOURCE_DIR}/headers/risipratemanager.h
    ${CMAKE_CURRENT_SOURCE_DIR}/headers/models/risipabstractbuddymodel.h
    ${CMAKE_CURRENT_SOURCE_DIR}/headers/models/risipaccountlistmodel.h
    ${CMAKE_CURRENT_SOURCE_DIR}/headers/models/risipcallhistorymodel.h
    ${CMAKE_CURRENT_SOURCE_DIR}/headers/models/risipmodels.h
    ${CMAKE_CURRENT_SOURCE_DIR}/headers/models/risipphonecontactsmodel.h
    ${CMAKE_CURRENT_SOURCE_DIR}/headers/models/risipphonenumbersmodel.h
    ${CMAKE_CURRENT_SOURCE_DIR}/headers/models/risipcountryratesmodel.h

)

qt_wrap_cpp(RISIPSDK_IFACE_MOC
    ${CMAKE_CURRENT_SOURCE_DIR}/headers/ittsprovider.h
    ${CMAKE_CURRENT_SOURCE_DIR}/headers/isttprovider.h
    TARGET risipsdk
)
qt_add_library(risipsdk STATIC ${RISIPSDK_SOURCES} ${RISIPSDK_HEADERS} ${RISIPSDK_IFACE_MOC})
set_target_properties(risipsdk PROPERTIES AUTOMOC ON)

# Declare the QML module — embeds qmldir as resource, enables QML_ELEMENT macros.
# Without NO_PLUGIN Qt generates risipsdkplugin (STATIC); call
# qt_import_qml_plugins(target) in each executable to import it.
qt_add_qml_module(risipsdk
    URI "Risip"
    VERSION 1.0
)

target_sources(risipsdk PRIVATE
    # ${RISIP_SOURCE_DIR}/flagicons.qrc # MISSING: flag images not in repo (optional for prototype)
    ${RISIP_SOURCE_DIR}/risipconfigs.qrc
)

target_compile_definitions(risipsdk
    PRIVATE  RISIP_SDK QT_DEPRECATED_WARNINGS
    PUBLIC   PJ_IS_LITTLE_ENDIAN=1 PJ_IS_BIG_ENDIAN=0 PJ_AUTOCONF
)

target_include_directories(risipsdk
    PUBLIC
        $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/headers>
        $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/headers/models>
        $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/headers/apploader>
        $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/headers/utils>
        $<BUILD_INTERFACE:${RISIP_PJSIP_INCLUDE_DIRS}>
    PRIVATE
        ${CMAKE_CURRENT_SOURCE_DIR}/pjsipwrapper
)

target_link_libraries(risipsdk
    PUBLIC
        Qt6::Gui Qt6::Core Qt6::Network Qt6::Qml Qt6::Quick Qt6::QuickControls2
        ${RISIP_PJSIP_LIBRARIES}
        ${RISIP_PLATFORM_LINK_FLAGS}
)

# PJSIP 2.14 uses PJSUA2_THROW macro — C++17 safe, no override needed

enable_testing()
# Use add_executable (not qt_add_executable) so Qt's Android APK machinery
# is not triggered for host-only test binaries.
add_executable(test_tts_provider test_tts_provider.cpp)
target_link_libraries(test_tts_provider PRIVATE Qt6::Test risipsdk)
add_test(NAME TtsProvider COMMAND test_tts_provider)

add_executable(test_stt_provider test_stt_provider.cpp)
target_link_libraries(test_stt_provider PRIVATE Qt6::Test risipsdk)
add_test(NAME SttProvider COMMAND test_stt_provider)

# SIP integration tests — require env vars SIP_USER / SIP_PASS
# Run sequentially (PJSIP singleton): ctest -j1 --timeout 60
add_executable(test_sip_connection test_sip_connection.cpp)
target_link_libraries(test_sip_connection PRIVATE Qt6::Test risipsdk)
add_test(NAME SipConnection COMMAND test_sip_connection)
set_tests_properties(SipConnection PROPERTIES TIMEOUT 30)

add_executable(test_sip_call test_sip_call.cpp)
target_link_libraries(test_sip_call PRIVATE Qt6::Test risipsdk)
add_test(NAME SipCall COMMAND test_sip_call)
set_tests_properties(SipCall PROPERTIES TIMEOUT 60)
