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

#.rst:
#
# FetchZ3.cmake
# ---------------
#
# - Build Z3 Prover .
#  This Script add and build Z3 Throem Prover as a cmake ExternalProject
#  Writitin for qsym project https://github.com/wissem01chiha/qsym
#  Require the follwing varibale to be set before calling
#       Z3_VERSION
#       Python3_EXECUTABLE for old versions only
# Note this needs a suitbale version of python to be installed
# properlly, older Z3 version smay not work with last python3 release,
# python2 is out of support
# This script conatin patches for very old z3 version for compatibilty with projects
# using leagcy versions
# note for old z3 version that require specila python packages this cretes a virtuel
# envirment in the current invoktion script diretory ${CMAKE_SOURCE_DIR} and install
# all required package in it for python3 it should have python3.14-venv installed on your system
# on ubuntu this could be done via
#  sudo apt install python3.14-venv
# this step is not managed by the Z3.cmake script for now
# https://github.com/Z3Prover/z3.git
# Supported Z3 versions
#   4.5.0-last release

include(FetchPythonModule)
include(SetPythonVersion)
include(ExternalProject)

if(NOT DEFINED Z3_VERSION)
    message(
        FATAL_ERROR "Z3 version must be specified with the Z3_VERSION variable."
    )
endif()
if(NOT DEFINED Z3_INSTALL_DIR)
    set(Z3_INSTALL_DIR "${CMAKE_CURRENT_BINARY_DIR}/third_party/z3")
endif()

if(Z3_VERSION VERSION_LESS_EQUAL "4.16.0")
    # older version of Z3 update_api.py and mk_util.py scripts uses
    # python distutils.sysconfig which is removed in newer python
    # versions > 3.12 so we chekc the current python version, if it
    # > 3.12 we install the  setuptools package which now provide the
    # distutils module
    set_python_version()
    if(PYTHON_VERSION_STRING VERSION_GREATER_EQUAL "3.12")
        fetch_python_module(setuptools)
    endif()

    set(_z3_patch_args "")
    if(CMAKE_VERSION VERSION_GREATER_EQUAL "4.0")
        set(Z3_PATCH_SCRIPT
            "${CMAKE_CURRENT_LIST_DIR}/module-patches/Z3/Z3.cmake")
        # check if the patches script for z3 exist or not, Z3 patches
        # should be all distributed along this script inside the patches/
        # subdirectory wrt to this file location
        if(NOT EXISTS "${Z3_PATCH_SCRIPT}")
            message(FATAL_ERROR "Missing ${Z3_PATCH_SCRIPT} script file.")
        endif()
        set(_z3_patch_args
            PATCH_COMMAND "${CMAKE_COMMAND}" "-DZ3_SOURCE_DIR=<SOURCE_DIR>" -P
            "${Z3_PATCH_SCRIPT}")
    endif()

    # older z3 uses std::unary_function, which MSVC 14.44 headers
    # no longer provide here c++17 removed it, without /std:c++17
    # qe_vartest.h never includes <functional> and causes compilation issues
    # with newer toolchains
    set(_z3_cxx_flags "${CMAKE_CXX_FLAGS}")
    if(MSVC)
        string(APPEND _z3_cxx_flags " /FIfunctional /D_HAS_AUTO_PTR_ETC=1")
    elseif(WIN32 AND CMAKE_CXX_COMPILER_ID MATCHES "Clang")
        string(APPEND _z3_cxx_flags
               " -include functional -D_HAS_AUTO_PTR_ETC=1")
    endif()

    ExternalProject_Add(
        z3
        PREFIX "${CMAKE_BINARY_DIR}/_deps/z3"
        GIT_REPOSITORY https://github.com/Z3Prover/z3.git
        GIT_TAG z3-${Z3_VERSION}
        CMAKE_ARGS -DBUILD_LIBZ3_SHARED=${BUILD_SHARED_LIBS}
                   -DENABLE_EXAMPLE_TARGETS=OFF
                   -DCMAKE_CXX_FLAGS=${_z3_cxx_flags}
                   -DUSE_LIB_GMP=OFF
                   -DUSE_OPENMP=OFF
                   -DPYTHON_EXECUTABLE=${Python3_EXECUTABLE}
                   -DBUILD_PYTHON_BINDINGS=OFF
                   -DBUILD_DOTNET_BINDINGS=OFF
                   -DBUILD_JAVA_BINDINGS=OFF
                   -DENABLE_TRACING_FOR_NON_DEBUG=FALSE
                   -DCMAKE_INSTALL_PREFIX=${Z3_INSTALL_DIR}
                   -DCMAKE_POLICY_VERSION_MINIMUM=3.5
                   _z3_patch_args)
    ExternalProject_Add_Step(
        z3 bootstrap
        COMMAND ${Python3_EXECUTABLE} <SOURCE_DIR>/contrib/cmake/bootstrap.py
                create
        DEPENDEES download
        DEPENDERS configure)
    ExternalProject_Get_Property(z3 SOURCE_DIR)
else()
    ExternalProject_Add(
        z3
        PREFIX "${CMAKE_BINARY_DIR}/_deps/z3"
        GIT_REPOSITORY https://github.com/Z3Prover/z3.git
        GIT_TAG z3-${Z3_VERSION}
        CMAKE_ARGS -DBUILD_LIBZ3_SHARED=${BUILD_SHARED_LIBS}
                   -DPYTHON_EXECUTABLE=${Python3_EXECUTABLE}
                   -DZ3_BUILD_EXECUTABLE=OFF
                   -DZ3_BUILD_TEST_EXECUTABLES=OFF
                   -DZ3_ENABLE_EXAMPLE_TARGETS=OFF
                   -DZ3_SINGLE_THREADED=OFF
                   -DZ3_USE_LIB_GMP=OFF
                   -DZ3_LINK_TIME_OPTIMIZATION=OFF
                   -DZ3_BUILD_DOCUMENTATION=OFF
                   -DWARNINGS_AS_ERRORS=OFF
                   -DZ3_BUILD_PYTHON_BINDINGS=OFF
                   -DZ3_BUILD_DOTNET_BINDINGS=OFF
                   -DCMAKE_INSTALL_PREFIX=${Z3_INSTALL_DIR})
endif()

ExternalProject_Get_Property(z3 BINARY_DIR)
set(Z3_DIR ${BINARY_DIR})
find_package(Z3 CONFIG REQUIRED)
