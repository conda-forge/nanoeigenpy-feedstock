#!bin/sh

rm -rf build

mkdir build && cd build

Python_INCLUDE_DIR=$($PYTHON -c "import sysconfig; print(sysconfig.get_path('include'))")

cmake ${CMAKE_ARGS} .. \
    -DCMAKE_BUILD_TYPE=Release \
    -DCMAKE_INSTALL_PREFIX="$PREFIX" \
    -DCMAKE_PREFIX_PATH="$PREFIX" \
    -GNinja \
    -DBUILD_WITH_CHOLMOD_SUPPORT=ON \
    -DPython_EXECUTABLE="$PYTHON" \
    -DPython_INCLUDE_DIR="$Python_INCLUDE_DIR" \
    -DBUILD_TESTING=OFF

# build
cmake --build . --parallel ${CPU_COUNT}
# install
cmake --build . --target install
