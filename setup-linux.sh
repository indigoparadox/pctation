git submodule update --init
pushd "external/vcpkg"
VCPKG_DEFAULT_TRIPLET=x64-linux
#./bootstrap-vcpkg.sh
./vcpkg install fmt spdlog gsl-lite imgui glbinding glm
if [ ! -d /usr/include/SDL2 ]; then
   ./vcpkg install sdl2
fi
popd
