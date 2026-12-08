# SPDX-FileCopyrightText: 2026 Pier Luigi Fiorini
# SPDX-License-Identifier: MIT

# liri_add_qml_module(<target> URI <uri> SOURCES <file>... [LIBRARIES <library>...])
#
# Builds the module into <build>/qml and installs it to CMAKE_INSTALL_QMLDIR.
function(liri_add_qml_module target)
    cmake_parse_arguments(PARSE_ARGV 1 arg "" "URI" "SOURCES;LIBRARIES")
    string(REPLACE "." "/" module_path "${arg_URI}")
    set(output_dir "${PROJECT_BINARY_DIR}/qml/${module_path}")

    qt_add_qml_module(${target}
        URI "${arg_URI}"
        VERSION 1.0
        PLUGIN_TARGET ${target}
        OUTPUT_DIRECTORY "${output_dir}"
        SOURCES ${arg_SOURCES}
    )
    # The generated type registration includes headers by file name
    target_include_directories(${target} PRIVATE "${CMAKE_CURRENT_SOURCE_DIR}")
    target_link_libraries(${target} PRIVATE ${arg_LIBRARIES})

    install(TARGETS ${target} LIBRARY DESTINATION "${CMAKE_INSTALL_QMLDIR}/${module_path}")
    install(FILES "${output_dir}/qmldir" "${output_dir}/${target}.qmltypes"
        DESTINATION "${CMAKE_INSTALL_QMLDIR}/${module_path}")
endfunction()
