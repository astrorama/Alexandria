CMAKE_MINIMUM_REQUIRED(VERSION 3.25)

# Explicit top-level project declaration required by recent CMake versions.
project(Alexandria LANGUAGES CXX)

#---------------------------------------------------------------
# Load macros and functions for Elements-based projects
find_package(ElementsProject)
#---------------------------------------------------------------
add_definitions(-D_LIBCPP_ENABLE_CXX17_REMOVED_UNARY_BINARY)

set(CXX_SUGGEST_OVERRIDE ON
    CACHE STRING "Enable the -Wsuggest-override warning"
    FORCE)

# Declare project name and version
elements_project(Alexandria 3.0.0 USE Elements 7.0.0 DESCRIPTION "SDC-CH common library for the Euclid project")
