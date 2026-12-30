#!/bin/bash
#
# This is the utility to install pybind11 in the Example tree
#
# create the build directory if needed and verify that we can enter it
if ! mkdir -p build || ! cd build/; then
    echo "Error: cannot create or enter the build directory 'build'." >&2
    exit 1
fi
#
# run cmake
#
# this creates the dynamic libraries and optimised code
cmake -D PYBIND11_TEST=OFF -D PYBIND11_INSTALL=ON -D CMAKE_BUILD_TYPE=Release -D CMAKE_INSTALL_PREFIX=../../../Examples/ ../

# uncomment this line (and comment the previous one)
#if you want to debug, this also creates the static libraries

#cmake -D CMAKE_BUILD_TYPE=Debug -D CMAKE_INSTALL_PREFIX=../../../Examples/ ../

#compile
make
#install
make install
# remove build directory
if ! cd ..; then
    echo "Error: cannot return to the installation directory." >&2
    exit 1
fi
rm -r -f build/
