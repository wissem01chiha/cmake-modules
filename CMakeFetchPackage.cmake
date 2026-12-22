# Copyright 2026,  Wissem Chiha.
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
# FetchPackage
# ------------
#
# Fetch a package using the rules in Fetch<Package>.cmake, located in
# the same directory as this module.
#
# .. command:: fetch_package
#
#  .. code-block:: cmake
#
#    fetch_package(<Package> [<version>] [COMPONENTS <component>...])
#

include_guard(GLOBAL)

set(_FETCH_PACKAGE_DIR
    "${CMAKE_CURRENT_LIST_DIR}"
    CACHE INTERNAL "Directory containing the Fetch<Package>.cmake files")

# a macro, so variables set by the package file reach the caller.
macro(fetch_package package)
    cmake_parse_arguments(_fp "" "VERSION" "COMPONENTS" ${ARGN})
    # accept both "VERSION 4.8.1" and a plain "4.8.1"
    if(NOT _fp_VERSION)
        set(_fp_VERSION "${_fp_UNPARSED_ARGUMENTS}")
    endif()
    if(_fp_VERSION)
        set(${package}_VERSION "${_fp_VERSION}")
    endif()
    set(${package}_FIND_COMPONENTS "${_fp_COMPONENTS}")
    unset(${package}_FOUND)

    if(NOT EXISTS "${_FETCH_PACKAGE_DIR}/Fetch${package}.cmake")
        message(FATAL_ERROR "fetch_package: missing Fetch${package}.cmake "
                            "in ${_FETCH_PACKAGE_DIR}")
    endif()
    include("${_FETCH_PACKAGE_DIR}/Fetch${package}.cmake")
endmacro()
