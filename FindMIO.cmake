# Copyright 2026, Maxtek Consulting.
#
# SPDX-License-Identifier: MIT
#
# Distributed under the MIT Software License.
# (See accompanying file LICENSE.txt or copy at
# https://opensource.org/license/MIT)
#
# Original Author:
# 2026 Wissem Chiha <chihawissem08@gmail.com>

#.rst:
# FindMIO
# ---------------
#
# Find the mio file mapping library
# 
# The following variables are defined:
#
#   MIO_FOUND
#   MIO_INCLUDE_DIR
#   MIO_VERSION

include(FindPackageHandleStandardArgs)

find_path(MIO_INCLUDE_DIR
    NAMES mio.hpp
    HINTS "${CMAKE_CURRENT_LIST_DIR}"
    PATH_SUFFIXES
        include/mio
        single_include
        single_include/mio
        mio
)

# trying to get the mio version, note this is only set
# if the mio single header version is installed, otherwise 
# left empty
if(MIO_INCLUDE_DIR)
    file(READ "${MIO_INCLUDE_DIR}/mio.hpp" MIO_HPP_STRING)
    string(REGEX MATCH
     "#define[ \t]+MIO_VERSION_MAJOR[ \t]+([0-9]+)"
     _match "${MIO_HPP_STRING}")
     set(MIO_VERSION_MAJOR "${CMAKE_MATCH_1}")
    string(REGEX MATCH
     "#define[ \t]+MIO_VERSION_MINOR[ \t]+([0-9]+)"
     _match "${MIO_HPP_STRING}")
     set(MIO_VERSION_MINOR "${CMAKE_MATCH_1}")
    string(REGEX MATCH
     "#define[ \t]+MIO_VERSION_PATCH[ \t]+([0-9]+)"
     _match "${MIO_HPP_STRING}")
     set(MIO_VERSION_PATCH "${CMAKE_MATCH_1}")

    if(NOT "${MIO_VERSION_MAJOR}" STREQUAL "" AND
        NOT "${MIO_VERSION_MINOR}" STREQUAL "" AND
        NOT "${MIO_VERSION_PATCH}" STREQUAL "")
        set(MIO_VERSION "${MIO_VERSION_MAJOR}.${MIO_VERSION_MINOR}.${MIO_VERSION_PATCH}")
    endif()
endif(MIO_INCLUDE_DIR)

find_package_handle_standard_args(MIO
    REQUIRED_VARS MIO_INCLUDE_DIR
    VERSION_VAR MIO_VERSION
)
 