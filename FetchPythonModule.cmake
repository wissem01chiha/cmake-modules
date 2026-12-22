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
# FetchPythonModule
# ---------------
#
# Install Python 3 packages into a virtual environment inside the build tree.
#
# This module provides a helper that creates a Python virtual environment
# in a folder under ${CMAKE_BINARY_DIR} and installs the requested
# packages into it. The system Python installation is not modified.
#
# .. command:: fetch_python_module
#
#  .. code-block:: cmake
#
#    fetch_python_module(<packages>)
#
# Result Variables
# ^^^^^^^^^^^^^^^^
#
#   Python3_VENV_EXECUTABLE
#   Path to the Python interpreter of the virtual environment.

find_package(Python3 REQUIRED COMPONENTS Interpreter)

macro(fetch_python_module module)
    execute_process(
        COMMAND
            ${Python3_EXECUTABLE} -c
            "import sys; print(f'{sys.version_info.major}.{sys.version_info.minor}')"
        OUTPUT_VARIABLE PYTHON_VERSION_STR
        OUTPUT_STRIP_TRAILING_WHITESPACE)
    execute_process(COMMAND virtualenv venv OUTPUT_QUIET)
    execute_process(
        COMMAND ${Python3_EXECUTABLE} -m venv "${CMAKE_BINARY_DIR}/venv"
        RESULT_VARIABLE PYTHON_VENV_RESULT)
    if(NOT PYTHON_VENV_RESULT EQUAL 0)
        message(
            FATAL_ERROR
                "Failed to create virtual enviroment for Python ${PYTHON_VERSION_STR}"
        )
    endif()
    if(UNIX)
        set(Python3_VENV_EXECUTABLE "${CMAKE_BINARY_DIR}/venv/bin/python3")
        execute_process(COMMAND ${Python3_VENV_EXECUTABLE} -m pip install
                                ${module} RESULT_VARIABLE PIP_INSTALL_RESULT)
    elseif(WIN32)
        set(Python3_VENV_EXECUTABLE "${CMAKE_BINARY_DIR}/venv/Scripts/python3")
        execute_process(COMMAND ${Python3_VENV_EXECUTABLE} -m pip install
                                ${module} RESULT_VARIABLE PIP_INSTALL_RESULT)
    endif()
    if(NOT PIP_INSTALL_RESULT EQUAL 0)
        message(
            FATAL_ERROR
                "Failed to install ${module} for Python ${PYTHON_VERSION_STR}")
    endif()
endmacro()
