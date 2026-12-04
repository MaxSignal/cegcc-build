# Included after CMake's platform rules: drop -mwindows, which the
# mingw32ce gcc does not understand (CE executables are always GUI).
set(CMAKE_C_CREATE_WIN32_EXE "")
set(CMAKE_CXX_CREATE_WIN32_EXE "")
