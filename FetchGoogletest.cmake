# Copyright 2026, Wissem Chiha.
#
# SPDX-License-Identifier: MIT
#
# Distributed under the MIT Software License.
# (See accompanying file LICENSE.txt or copy at
# https://opensource.org/license/MIT)
#
# Original Author:
# 2026 Wissem Chiha <chihawissem08@gmail.com>

include(FetchContent)

if(NOT DEFINED Googletest_VERSION)
    message(
        FATAL_ERROR
            "Googletest version must be specified with the Googletest_VERSION variable."
    )
endif()

FetchContent_Declare(
    googletest
    URL https://github.com/google/googletest/archive/refs/tags/v${Googletest_VERSION}.zip
)
FetchContent_GetProperties(GTest)
if(WIN32)
    set(gtest_force_shared_crt
        ON
        CACHE BOOL "" FORCE)
endif()
FetchContent_MakeAvailable(googletest)
find_package(GoogleTest REQUIRED)
