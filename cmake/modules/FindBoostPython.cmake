# Normally, finding a boost component should rely on
#   find_package(Boost REQUIRED COMPONENTS python)
# But the packaging is now always the same: sometimes it will be python3,
# others python37, python2, python27, or just python
# (i.e. python3 for Fedora < 30, but python37 for Fedora >= 30 and MacOSX via Homebrew)
# We wrap all this in this module
#
# Defines:
#   BoostPython_FOUND
#   BoostPython_INCLUDE_DIRS
#   BoostPython_LIBRARIES

if (NOT BoostPython_FOUND)

    if(POLICY CMP0167)
        # this policy is related to the Boost find_package
        # please run "cmake --help-policy CMP0167" for more details
        if(NOT CMAKE_VERSION VERSION_LESS 3.30) # i.e CMAKE_VERSION >= 3.30
            cmake_policy(SET CMP0167 OLD)
        endif()
    endif()

#    find_package(PythonInterp ${PYTHON_EXPLICIT_VERSION} REQUIRED)
    find_package(Python ${PYTHON_EXPLICIT_VERSION} COMPONENTS Interpreter Development)

    # Explicit versions
    set (_BOOST_PYTHON_LIST "${Python_VERSION_MAJOR}${Python_VERSION_MINOR}" "${Python_VERSION_MAJOR}")


    # Only for python2, without suffix
    if (BoostPython_FIND_VERSION VERSION_LESS 3)
        list (APPEND _BOOST_PYTHON_LIST "")
    endif ()

    # Pick the most restrictive
    foreach (_BOOST_PYTHON IN LISTS _BOOST_PYTHON_LIST)
        message(STATUS "Trying to find BoostPython for python${_BOOST_PYTHON}")
        find_package(Boost QUIET COMPONENTS "python${_BOOST_PYTHON}" "numpy${_BOOST_PYTHON}")
        if (Boost_FOUND)
            message(STATUS "Found BoostPython for python${_BOOST_PYTHON}")
            set (BoostPython_INCLUDE_DIRS ${Boost_INCLUDE_DIRS})
            set (BoostPython_LIBRARIES ${Boost_LIBRARIES})
            set (BoostPython_FOUND TRUE)
            break ()
        endif ()
    endforeach ()

    include(FindPackageHandleStandardArgs)
    find_package_handle_standard_args(BoostPython DEFAULT_MSG BoostPython_INCLUDE_DIRS BoostPython_LIBRARIES)
    mark_as_advanced(BoostPython_FOUND BoostPython_INCLUDE_DIRS BoostPython_LIBRARIES)
endif ()
