find_package(Qt6 REQUIRED COMPONENTS QuickTest Quick Qml QuickControls2)

qt_add_executable(RisipAppQmlTests
    main_test.cpp
)

# Production QML resources — gives test binary access to qrc:/ui/base/*.qml
target_sources(RisipAppQmlTests PRIVATE
    ${CMAKE_SOURCE_DIR}/qml.qrc
)

target_link_libraries(RisipAppQmlTests PRIVATE
    Qt6::Core
    Qt6::Gui
    Qt6::Qml
    Qt6::Quick
    Qt6::QuickControls2
    Qt6::QuickTest
    risipsdk
    risipsdkplugin
)

set_target_properties(RisipAppQmlTests PROPERTIES
    AUTOMOC ON
    RUNTIME_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}/bin"
)

qt_import_qml_plugins(RisipAppQmlTests)

# Test QML files are read from the source dir at test-run time via -input
add_test(
    NAME QmlUiTests
    COMMAND RisipAppQmlTests -input "${CMAKE_CURRENT_SOURCE_DIR}"
    WORKING_DIRECTORY "${CMAKE_BINARY_DIR}/bin"
)
