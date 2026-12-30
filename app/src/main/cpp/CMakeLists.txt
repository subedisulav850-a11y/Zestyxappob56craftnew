
cmake_minimum_required(VERSION 3.22.1)

project(zesty_core)

add_library(
    zesty_core
    SHARED
    native-lib.cpp
    protect.cpp
)

# Android system libraries
find_library(log-lib log)
find_library(android-lib android)
find_library(z-lib z)

# Link required libraries
target_link_libraries(
    zesty_core
    PRIVATE
    ${log-lib}
    ${android-lib}
    ${z-lib}
)

# C++ configuration
target_compile_features(zesty_core PRIVATE cxx_std_17)

target_compile_options(
    zesty_core
    PRIVATE
    -fvisibility=hidden
    -O3
    -ffunction-sections
    -fdata-sections
)

# Linker optimization
target_link_options(
    zesty_core
    PRIVATE
    -Wl,--gc-sections
)
