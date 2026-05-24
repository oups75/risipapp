cmake_minimum_required(VERSION 3.21)
project(RisipVoipSDK VERSION 1.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# Set RISIP_SOURCE_DIR for use in subdirectories
set(RISIP_SOURCE_DIR ${CMAKE_CURRENT_SOURCE_DIR})

find_package(Qt6 REQUIRED COMPONENTS Gui Core Network Qml Quick QuickControls2 Test)
qt_standard_project_setup()

add_subdirectory(src/risipsdk)
add_subdirectory(src/app)
