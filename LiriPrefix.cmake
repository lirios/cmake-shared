# SPDX-FileCopyrightText: 2026 Pier Luigi Fiorini
# SPDX-License-Identifier: MIT

## Include Liri installation directories:
include(LiriInstallDirs)

## Configure installation paths for shell scripts:
foreach(path IN ITEMS
        CMAKE_INSTALL_PREFIX
        CMAKE_INSTALL_FULL_BINDIR
        CMAKE_INSTALL_FULL_LIBDIR
        CMAKE_INSTALL_FULL_DATADIR
        CMAKE_INSTALL_FULL_QMLDIR
        CMAKE_INSTALL_FULL_PLUGINSDIR)
    string(REPLACE "'" "'\\''" "${path}_SH" "${${path}}")
endforeach()
configure_file(
    "${CMAKE_CURRENT_LIST_DIR}/assets/prefix.sh.in"
    "${PROJECT_BINARY_DIR}/prefix.sh"
    @ONLY NEWLINE_STYLE UNIX
)
