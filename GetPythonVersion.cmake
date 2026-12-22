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

function(get_python_version OUTPUT_VAR)
    set(${OUTPUT_VAR}
        "${Python3_VERSION_MAJOR}.${Python3_VERSION_MINOR}"
        PARENT_SCOPE)
endfunction()
