# SPDX-FileCopyrightText: 2026 Pier Luigi Fiorini
# SPDX-License-Identifier: MIT

include(GNUInstallDirs)

if(NOT DEFINED CMAKE_INSTALL_QMLDIR)
    set(CMAKE_INSTALL_QMLDIR "${CMAKE_INSTALL_LIBDIR}/qt6/qml" CACHE STRING "Install directory for QML modules")
endif()
if(NOT DEFINED CMAKE_INSTALL_PLUGINSDIR)
    set(CMAKE_INSTALL_PLUGINSDIR "${CMAKE_INSTALL_LIBDIR}/qt6/plugins" CACHE STRING "Install directory for Qt plugins")
endif()

GNUInstallDirs_get_absolute_install_dir(CMAKE_INSTALL_FULL_QMLDIR CMAKE_INSTALL_QMLDIR QMLDIR)
GNUInstallDirs_get_absolute_install_dir(CMAKE_INSTALL_FULL_PLUGINSDIR CMAKE_INSTALL_PLUGINSDIR PLUGINSDIR)
