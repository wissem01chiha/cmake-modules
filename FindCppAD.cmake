# ----------------------------------------------------------------------------
#  CppADCodeGen: C++ Algorithmic Differentiation with Source Code Generation:
#    Copyright (C) 2012 Ciengis
#    Copyright (C) 2020 Joao Leal
#
#  CppADCodeGen is distributed under multiple licenses:
#
#   - Eclipse Public License Version 1.0 (EPL1), and
#   - GNU General Public License Version 3 (GPL3).
#
#  EPL1 terms and conditions can be found in the file "epl-v10.txt", while
#  terms and conditions for the GPL3 can be found in the file "gpl3.txt".
# ----------------------------------------------------------------------------
#
# - Try to find CppAD
# Once done this will define
#  CPPAD_FOUND - System has CppAD
#  CPPAD_INCLUDE_DIRS - The CppAD include directories
#  CPPAD_LIBRARY_DIRS - The library directories needed to use CppAD
#  CPPAD_LIBRARIES    - The libraries needed to use CppAD

if(CPPAD_INCLUDES AND CPPAD_LIBRARIES)
    set(CPPAD_FIND_QUIETLY TRUE)
endif()

if(DEFINED CPPAD_HOME)

    find_path(
        CPPAD_INCLUDE_DIR
        NAMES cppad/cppad.hpp
        PATHS "${CPPAD_HOME}/include"
        NO_DEFAULT_PATH)

    find_library(
        CPPAD_LIBRARY cppad_lib
        PATHS "${CPPAD_HOME}/lib"
        NO_DEFAULT_PATH)

    set(CPPAD_INCLUDE_DIRS ${CPPAD_INCLUDE_DIR})
    set(CPPAD_LIBRARIES ${CPPAD_LIBRARY})
    set(CPPAD_FOUND TRUE)

else()

    find_package(PkgConfig)

    if(PKG_CONFIG_FOUND)
        pkg_check_modules(CPPAD QUIET cppad)
    endif()

    if(NOT CPPAD_FOUND)

        find_path(
            CPPAD_INCLUDE_DIR
            NAMES cppad/cppad.hpp
            HINTS "$ENV{CPPAD_HOME}"
            PATH_SUFFIXES include)

        find_library(
            CPPAD_LIBRARY cppad_lib
            HINTS "$ENV{CPPAD_HOME}/lib"
            PATH_SUFFIXES lib)

        if(CPPAD_INCLUDE_DIR)
            set(CPPAD_INCLUDE_DIRS ${CPPAD_INCLUDE_DIR})
        endif()

        if(CPPAD_LIBRARY)
            set(CPPAD_LIBRARIES ${CPPAD_LIBRARY})
        endif()

        include(FindPackageHandleStandardArgs)
        # handle the QUIETLY and REQUIRED arguments and set CPPAD_FOUND to TRUE
        # if all listed variables are TRUE
        find_package_handle_standard_args(CppAD DEFAULT_MSG CPPAD_INCLUDE_DIRS)

        mark_as_advanced(CPPAD_INCLUDE_DIRS CPPAD_LIBRARIES)

    endif()
endif()

if(CPPAD_FOUND)

    if(CppAD_FIND_VERSION)

        if(NOT CPPAD_VERSION)
            file(STRINGS ${CPPAD_INCLUDE_DIR}/cppad/configure.hpp
                 CPPAD_VERSION_LINE
                 REGEX "CPPAD_PACKAGE_STRING +\"cppad-[0-9]+(\\.[0-9]+)?\"")
            string(REGEX MATCH "[0-9]+(\\.[0-9]+)?" CPPAD_VERSION
                         "${CPPAD_VERSION_LINE}")
        endif()

        if(CppAD_FIND_VERSION_EXACT)
            if(NOT "${CPPAD_VERSION}" VERSION_EQUAL "${CppAD_FIND_VERSION}")
                set(CPPAD_FOUND FALSE)
                message(
                    FATAL_ERROR
                        "Found CppAD version '${CPPAD_VERSION}' but version '${CppAD_FIND_VERSION}' is required"
                )
            endif()
        else()
            if("${CPPAD_VERSION}" VERSION_LESS "${CppAD_FIND_VERSION}")
                set(CPPAD_FOUND FALSE)
                message(
                    FATAL_ERROR
                        "Found CppAD version '${CPPAD_VERSION}' but at least version '${CppAD_FIND_VERSION}' is required"
                )
            endif()
        endif()

    endif()

    if(CPPAD_FOUND AND NOT CPPAD_FIND_QUIETLY)
        message(STATUS "package CppAD ${CPPAD_VERSION} found")
    endif()

endif()
