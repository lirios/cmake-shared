# SPDX-FileCopyrightText: 2026 Pier Luigi Fiorini
# SPDX-License-Identifier: MIT

include(LiriInstallDirs)

# liri_add_qml_module(<target> URI <uri> [VERSION <version>]
#     [SOURCES <file>...] [LIBRARIES <library>...] [QML_FILES <file>...]
#     [RESOURCES <file>...] [RESOURCE_PREFIX <prefix>] [IMPORTS <uri>...]
#     [DEPENDENCIES <uri>...] [INSTALL_QML_SOURCE_DIR <directory>])
#
# VERSION defaults to 1.0. If the target exists, Qt creates a separate plugin
# and the caller installs the backing library. Otherwise the target is the plugin.
# The plugin and module metadata are installed under CMAKE_INSTALL_FULL_QMLDIR.
function(liri_add_qml_module target)
    cmake_parse_arguments(PARSE_ARGV 1 arg ""
        "URI;VERSION;RESOURCE_PREFIX;INSTALL_QML_SOURCE_DIR"
        "SOURCES;LIBRARIES;QML_FILES;RESOURCES;IMPORTS;DEPENDENCIES")

    if(NOT DEFINED arg_VERSION)
        set(arg_VERSION 1.0)
    endif()
    if(NOT QT_QML_OUTPUT_DIRECTORY)
        set(QT_QML_OUTPUT_DIRECTORY "${PROJECT_BINARY_DIR}/qml")
    endif()

    if(NOT TARGET ${target})
        set(plugin_args PLUGIN_TARGET ${target})
    else()
        set(plugin_args "")
    endif()
    set(resource_prefix_args "")
    if(DEFINED arg_RESOURCE_PREFIX)
        set(resource_prefix_args RESOURCE_PREFIX "${arg_RESOURCE_PREFIX}")
    endif()

    qt_add_qml_module(${target}
        URI "${arg_URI}"
        VERSION "${arg_VERSION}"
        ${plugin_args}
        ${resource_prefix_args}
        SOURCES ${arg_SOURCES}
        QML_FILES ${arg_QML_FILES}
        RESOURCES ${arg_RESOURCES}
        IMPORTS ${arg_IMPORTS}
        DEPENDENCIES ${arg_DEPENDENCIES}
    )
    if(plugin_args)
        # The generated type registration includes headers by file name.
        target_include_directories(${target} PRIVATE "${CMAKE_CURRENT_SOURCE_DIR}")
    endif()
    if(arg_LIBRARIES)
        target_link_libraries(${target} PRIVATE ${arg_LIBRARIES})
    endif()

    qt_query_qml_module(${target}
        PLUGIN_TARGET plugin_target
        TARGET_PATH module_path
        QMLDIR qmldir
        TYPEINFO typeinfo
    )
    set(install_dir "${CMAKE_INSTALL_FULL_QMLDIR}/${module_path}")
    install(TARGETS ${plugin_target} LIBRARY DESTINATION "${install_dir}")
    install(FILES "${qmldir}" "${typeinfo}" DESTINATION "${install_dir}")

    if(arg_INSTALL_QML_SOURCE_DIR)
        install(DIRECTORY "${arg_INSTALL_QML_SOURCE_DIR}"
            DESTINATION "${install_dir}"
            FILES_MATCHING PATTERN "*.qml" PATTERN "*.js" PATTERN "*.mjs")
    endif()
endfunction()
