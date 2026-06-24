cmake_minimum_required(VERSION 3.16)
project(Sitykha-Chroma VERSION 1.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

set(CMAKE_AUTOMOC ON)
set(CMAKE_AUTORCC ON)

find_package(Qt6 6.2 REQUIRED COMPONENTS Core Gui Quick DBus)

add_library(core STATIC
    core/KeyboardController.hpp
    core/KeyboardController.cpp
)

target_link_libraries(core PRIVATE Qt6::Core Qt6::DBus)

target_include_directories(core PUBLIC ${CMAKE_CURRENT_SOURCE_DIR}/core)

add_executable(Sitykha-Chroma
    main.cpp
)

qt_add_qml_module(Sitykha-Chroma
    URI "Sitykha.Chroma.UI"
    VERSION 1.0
    QML_FILES
        ui/Main.qml
        ui/ColorPicker.qml
)

target_link_libraries(Sitykha-Chroma PRIVATE
    Qt6::Core
    Qt6::Gui
    Qt6::Quick
    core
)
