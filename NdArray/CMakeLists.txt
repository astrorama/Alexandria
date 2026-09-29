CMAKE_MINIMUM_REQUIRED(VERSION 3.25)

elements_subdir(NdArray)

if(POLICY CMP0167)
    # this policy is related to the Boost find_package
    # please run "cmake --help-policy CMP0167" for more details
    if(NOT CMAKE_VERSION VERSION_LESS 3.30) # i.e CMAKE_VERSION >= 3.30
        cmake_policy(SET CMP0167 OLD)
    endif()
endif()

elements_depends_on_subdirs(AlexandriaKernel)
elements_depends_on_subdirs(ElementsKernel)

find_package(Boost REQUIRED COMPONENTS iostreams)

#===== Libraries ===============================================================
list(APPEND NDARRAY_SOURCES src/Operations.cpp)

if (Boost_VERSION GREATER "105800" OR Boost_VERSION VERSION_GREATER "1.58.0")
    list(APPEND NDARRAY_SOURCES src/NpyCommon.cpp)
endif ()

elements_add_library(NdArray ${NDARRAY_SOURCES}
        LINK_LIBRARIES AlexandriaKernel Boost
        PUBLIC_HEADERS NdArray)

#===== Boost tests =============================================================
elements_add_unit_test(NdArray_test tests/src/NdArray_test.cpp
        LINK_LIBRARIES NdArray TYPE Boost)
elements_add_unit_test(NdArrayOps_test tests/src/NdArrayOps_test.cpp
        LINK_LIBRARIES NdArray TYPE Boost)

if (Boost_VERSION GREATER "105800" OR Boost_VERSION VERSION_GREATER "1.58.0")
    elements_add_unit_test(Npy_test tests/src/Npy_test.cpp
            LINK_LIBRARIES NdArray TYPE Boost)

    elements_add_unit_test(NpyMmap_test tests/src/NpyMmap_test.cpp
            LINK_LIBRARIES NdArray TYPE Boost)
else ()
    message(WARNING "Boost Endian added after Boost 1.58 (Found ${Boost_VERSION}). Disabling NdArray I/O tests")
endif ()
