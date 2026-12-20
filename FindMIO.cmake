# Copyright 2026, Maxtek Consulting.
#
# SPDX-License-Identifier: MIT
#
# Distributed under the MIT Software License.
#
# Original Author:
# 2026 Wissem Chiha <chihawissem08@gmail.com>

# Try to find the m
# 
#   ${MIO_FOUND}
#   ${MIO_INCLUDE_DIR}


include(FindPackageHandleStandardArgs)

find_path(MIO_INCLUDE_DIR NAMES mio.hpp)

# look for the mio version 
find_path(MIO_PC_DIR NAMES mio.pc)

find_package_handle_standard_args(mio 
    "Could not find mio headers ${DEFAULT_MSG}" 
        MIO_INCLUDE_DIR)

 