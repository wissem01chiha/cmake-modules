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

#
# SetPythonVersion
# ---------------
#
# Result Variables
# ^^^^^^^^^^^^^^^^
#
#   PYTHON_VERSION_STRING
#

find_package(Python3 REQUIRED COMPONENTS Interpreter)

macro(set_python_version)
    execute_process(
        COMMAND
            ${Python3_EXECUTABLE} -c
            "import sys; print(f'{sys.version_info.major}.{sys.version_info.minor}')"
        OUTPUT_VARIABLE PYTHON_VERSION_STRING
        OUTPUT_STRIP_TRAILING_WHITESPACE)
endmacro()
