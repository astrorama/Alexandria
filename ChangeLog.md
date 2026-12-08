# Changelog

Project Coordinators: Florian Dubath @fdubath

The format is based on [Keep a Changelog](http://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

Note: the issue number refer to SDC-CH internal tracking.


## [Unreleased]

### Changed
 - Update Alexandria to 3.0 and move to Elements 7.x.
 - Run Jenkins builds on EDEN 4.0 instead of EDEN 3.1.
 - Change the path overloads of `NdArray`'s `readNpy` and `writeNpy` to accept 
   `Elements::Path::Item` instead of `boost::filesystem::path`. Stream overloads are unchanged.

### Fixed
 - Declare the top-level CMake project explicitly and preserve Boost package discovery for `XYDataset` with CMake 3.30 and later.
 - Support Boost.Process in `NdArray` tests both before and starting with Boost 1.88.
 - Fix build errors by including the required Elements program and Boost quoted-string headers explicitly.


## [2.33.1] 2026-11-06

### Changed
 - Move Jenkins to EDEN 4.0 and integration-library release 11, with test, quality, documentation, and release-test steps enabled.
 - Switch the Elements dependency from 6.3.7 to 6.3.4.


## [2.33.0] 2026-06-19

### Changed
 - Switch to Elements 6.3.7 and apply pre-commit formatting.

### Fixed
 - Add a missing `<cmath>` include.


## [2.32.2] 2026-05-08

### Changed
 - Remove duplicate minimum CMake version declarations from subprojects.

## [2.32.1] 2026-05-08

### Changed
 - Switch to Elements 6.3.6.


## [2.32.0] 2025-05-16

### Changed
 - Adjust the minimum CMake version and update the CI dependency setup action to v3.7.
### Fixed
 - Use Elements 6.3.4 to build on Fedora 42.

## [2.31.4] 2025-03-10

### Changed
 - Switch to Elements 6.3.3 and update the dependency list.

### Fixed
 - Fix a Pyston test and add missing test coverage.


## [2.31.3] 2024-07-18

### Changed
 - Use Elements 6.3.2 for the Conda build.

## [2.31.3] 2024-07-05

### Fixed
 - Accept multiple spaces in photometric filter mapping files.


## [2.31.2] 2024-05-08

### Changed
 - Switch to Elements 6.3.0.


## [2.31.1] 2024-02-02

### Added
 - Add element-wise addition and multiplication for `NdArray`.

### Fixed
 - The 2.30.3 backport also includes the C++17 and pre-1.81 Boost compatibility fixes from 2.31.0.


## [2.31.0] 2023-10-06

### Changed
 - Switch to Elements 6.2.3

## [2.30.3] 2023-09-01

### Changed
 - Remove the unary_function


## [2.30.2] 2023-08-30

### Changed
 - Switch to Elements 6.2.2

### Fixed
 - gcc13 fix

## [2.30.1] 2023-06-28

### Fixed
 - Fix a bug in the computation of the PDF mode area computation
