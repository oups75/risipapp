qt_add_executable(sipphone
    main.cpp
)

target_link_libraries(sipphone PRIVATE
    Qt6::Core Qt6::Gui Qt6::Qml Qt6::Quick Qt6::QuickControls2
    risipsdk
)

if(ANDROID)
    target_link_libraries(sipphone PRIVATE Qt6::Core)
    set_target_properties(sipphone PROPERTIES
        QT_ANDROID_PACKAGE_SOURCE_DIR "${CMAKE_CURRENT_SOURCE_DIR}/android"
    )
endif()

target_include_directories(sipphone PRIVATE
    ${RISIP_SOURCE_DIR}/src/risipsdk/headers
)
