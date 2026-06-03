cmake_minimum_required(VERSION 3.22)

project(netlist_coords_re LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# Path to sibling naja-verilog folder
set(NAJA_VERILOG_DIR "${CMAKE_CURRENT_LIST_DIR}/../naja-verilog")
set(LEFDEF_DIR "${CMAKE_CURRENT_LIST_DIR}/../lefdef")

# Optional: avoid needing flex/bison every time if generated sources are available
# set(PREGENERATED_PARSER_SOURCES ON CACHE BOOL "" FORCE)

add_subdirectory(
    "${NAJA_VERILOG_DIR}"
    "${CMAKE_BINARY_DIR}/naja-verilog-build"
)

add_executable(netlist_coords_re
    src/ParseNetlist.cpp
    src/RegisterAlgorithm.cpp
    src/NetlistGraph.cpp
    src/ExtractRegisters.cpp
    src/ParseDef.cpp
)

#     src/RELICImplementation.cpp
#     src/RunRELIC.cpp

target_include_directories(netlist_coords_re
    PRIVATE
        "${CMAKE_CURRENT_LIST_DIR}/src"
        "${LEFDEF_DIR}/def/def"
)

target_link_directories(netlist_coords_re
    PRIVATE
        "${LEFDEF_DIR}/def/lib"
)

target_link_libraries(netlist_coords_re
    PRIVATE
        naja_verilog
        def
        stdc++fs
)

set_target_properties(netlist_coords_re PROPERTIES
    RUNTIME_OUTPUT_DIRECTORY "${CMAKE_CURRENT_LIST_DIR}/.."
)