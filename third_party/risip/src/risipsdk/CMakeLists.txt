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
    apploader/risipapplicationsettings.cpp apploader/risipuiloader.cpp
    utils/qqmlsortfilterproxymodel.cpp utils/filter.cpp utils/sorter.cpp
    utils/stopwatch.cpp models/risipaccountlistmodel.cpp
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

add_library(risipsdk_obj OBJECT ${RISIPSDK_SOURCES})
set_target_properties(risipsdk_obj PROPERTIES AUTOMOC ON)

# Add all headers to the target so AUTOMOC can find them
# Mark them as HEADER_FILE_ONLY so they don't get compiled as source
file(GLOB_RECURSE RISIPSDK_HEADERS "${CMAKE_CURRENT_SOURCE_DIR}/headers/*.h")
foreach(header_file ${RISIPSDK_HEADERS})
    list(APPEND RISIPSDK_SOURCES_WITH_HEADERS ${header_file})
endforeach()
set_source_files_properties(${RISIPSDK_HEADERS} PROPERTIES HEADER_FILE_ONLY TRUE)
target_sources(risipsdk_obj PRIVATE ${RISIPSDK_HEADERS})

target_sources(risipsdk_obj PRIVATE
    # ${RISIP_SOURCE_DIR}/flagicons.qrc # MISSING: flag images not in repo (optional for prototype)
    ${RISIP_SOURCE_DIR}/risipconfigs.qrc
)

target_compile_definitions(risipsdk_obj PRIVATE
    RISIP_SDK PJ_IS_LITTLE_ENDIAN=1 PJ_IS_BIG_ENDIAN=0 PJ_AUTOCONF QT_DEPRECATED_WARNINGS
)

target_include_directories(risipsdk_obj
    PUBLIC
        $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/headers>
        $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/headers/models>
        $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/headers/apploader>
        $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/headers/utils>
        $<BUILD_INTERFACE:${RISIP_PJSIP_INCLUDE_DIRS}>
    PRIVATE
        ${CMAKE_CURRENT_SOURCE_DIR}/pjsipwrapper
)

target_link_libraries(risipsdk_obj
    PUBLIC
        Qt6::Gui Qt6::Core Qt6::Network Qt6::Qml Qt6::Quick Qt6::QuickControls2
        ${RISIP_PJSIP_LIBRARIES}
        ${RISIP_PLATFORM_LINK_FLAGS}
)

enable_testing()
qt_add_executable(test_tts_provider test_tts_provider.cpp)
target_link_libraries(test_tts_provider PRIVATE Qt6::Test risipsdk_obj)
add_test(NAME TtsProvider COMMAND test_tts_provider)

qt_add_executable(test_stt_provider test_stt_provider.cpp)
target_link_libraries(test_stt_provider PRIVATE Qt6::Test risipsdk_obj)
add_test(NAME SttProvider COMMAND test_stt_provider)
