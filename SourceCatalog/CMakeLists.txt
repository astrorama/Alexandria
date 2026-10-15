CMAKE_MINIMUM_REQUIRED(VERSION 3.25)

elements_subdir(SourceCatalog)

if(POLICY CMP0167)
  # this policy is related to the Boost find_package
  # please run "cmake --help-policy CMP0167" for more details
  if(NOT CMAKE_VERSION VERSION_LESS 3.30) # i.e CMAKE_VERSION >= 3.30
    cmake_policy(SET CMP0167 OLD)
  endif()
endif()

elements_depends_on_subdirs(Table)
elements_depends_on_subdirs(GridContainer)

elements_depends_on_subdirs(ElementsKernel)

find_package(Boost REQUIRED COMPONENTS filesystem thread system)


#===== Libraries ===============================================================

elements_add_library(SourceCatalog src/lib/*.cpp
                  LINK_LIBRARIES ${CMAKE_DL_LIBS} Boost Table GridContainer
                  INCLUDE_DIRS Boost Table
                  PUBLIC_HEADERS SourceCatalog)

if(ELEMENTS_HIDE_WARNINGS)
  if(UNIX)
    set_property(SOURCE src/lib/FluxErrorPair.cpp
                 PROPERTY COMPILE_FLAGS -Wno-float-equal)
  endif()
endif()

#===== Boost tests =============================================================


elements_add_unit_test(Photometry_test tests/src/SourceAttributes/Photometry_test.cpp
                       LINK_LIBRARIES SourceCatalog TYPE Boost)

elements_add_unit_test(PhotometryAttributeFromRow_test tests/src/SourceAttributes/PhotometryAttributeFromRow_test.cpp
                       LINK_LIBRARIES SourceCatalog TYPE Boost)

elements_add_unit_test(Coordinates_test tests/src/SourceAttributes/Coordinates_test.cpp
                       LINK_LIBRARIES SourceCatalog TYPE Boost)

elements_add_unit_test(SpectroscopicRedshift_test tests/src/SourceAttributes/SpectroscopicRedshift_test.cpp
                       LINK_LIBRARIES SourceCatalog TYPE Boost)

elements_add_unit_test(SpectroscopicRedshiftAttributeFromRow_test tests/src/SourceAttributes/SpectroscopicRedshiftAttributeFromRow_test.cpp
                       LINK_LIBRARIES SourceCatalog TYPE Boost)

elements_add_unit_test(Source_test tests/src/Source_test.cpp
                       LINK_LIBRARIES SourceCatalog TYPE Boost)

elements_add_unit_test(Catalog_test tests/src/Catalog_test.cpp
                       LINK_LIBRARIES SourceCatalog TYPE Boost)

elements_add_unit_test(CatalogFromTable_test tests/src/CatalogFromTable_test.cpp
                       LINK_LIBRARIES SourceCatalog TYPE Boost)

#-------------------------------------------------------------------------------

elements_add_unit_test(SourceCatalog_all_attribute_tests tests/src/SourceAttributes/*_test.cpp
                       LINK_LIBRARIES SourceCatalog TYPE Boost)

elements_add_unit_test(SourceCatalog_all_tests tests/src/*_test.cpp
                       LINK_LIBRARIES SourceCatalog TYPE Boost)

#-------------------------------------------------------------------------------
