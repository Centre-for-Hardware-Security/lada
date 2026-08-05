cmake_minimum_required(VERSION 3.16)

project(FFGroupViewer VERSION 1.0.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)
set(CMAKE_AUTOMOC ON)
set(CMAKE_AUTOUIC OFF)
set(CMAKE_AUTORCC OFF)

option(FF_VIEWER_NATIVE_OPTIMIZATION
    "Enable -march=native for the fastest build on the current machine" ON)

find_package(Qt5 5.12 REQUIRED COMPONENTS Widgets Gui OpenGL)

add_executable(ff_group_viewer
    src/main.cpp
    src/MainWindow.cpp
    src/MainWindow.h
    src/PlotWidget.cpp
    src/PlotWidget.h
    src/DataLoader.cpp
    src/DataLoader.h
    src/DataModel.h
)

target_link_libraries(ff_group_viewer PRIVATE
    Qt5::Widgets
    Qt5::Gui
    Qt5::OpenGL
)

target_compile_options(ff_group_viewer PRIVATE
    $<$<CXX_COMPILER_ID:GNU,Clang>:-Wall;-Wextra;-Wpedantic>
    $<$<AND:$<CONFIG:Release>,$<CXX_COMPILER_ID:GNU,Clang>>:-O3>
)

if(FF_VIEWER_NATIVE_OPTIMIZATION)
    target_compile_options(ff_group_viewer PRIVATE
        $<$<AND:$<CONFIG:Release>,$<CXX_COMPILER_ID:GNU,Clang>>:-march=native>)
endif()

include(CheckIPOSupported)
check_ipo_supported(RESULT ipo_supported OUTPUT ipo_error)
if(ipo_supported)
    set_property(TARGET ff_group_viewer PROPERTY INTERPROCEDURAL_OPTIMIZATION_RELEASE TRUE)
endif()

install(TARGETS ff_group_viewer RUNTIME DESTINATION bin)
