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
# Findliburdf
# -----------
#
# Find the urdf file manipulation library
#
# .. code-block:: cmake
#
#   find_package(urdf [<version>] [...])
#
# Imported Targets
# ^^^^^^^^^^^^^^^^
#
# The following targets are imported into the project:
#
#    - ``urdf::urdf``
#
# Result Variables
# ^^^^^^^^^^^^^^^^
# This module defines the following variables:
# 
#  LIBURDF_INCLUDE_DIR  The directory containing the liburdf headers.
#  LIBURDF_LIBRARY      The liburdf libraries to link against.
#  LIBURDF_VERSION      library version
#  LIBURDF_FOUND        True if the library was found.
