This is meta-repository to build entire CeGCC toolchain.

The toolchain is based on:

- binutils 2.46.1 (downloaded and patched by build.sh)
- GCC 12.5.0 (downloaded and patched by build.sh)
- mingwrt / w32api for Windows CE (git submodules)

binutils and GCC are no longer git submodules; ``build.sh`` downloads
the upstream release tarballs, verifies their SHA256 checksums and
applies the mingw32ce patches from the ``patches/`` directory.  Only
the ``mingw`` and ``w32api`` submodules are still required.

Build requirements on the host: a C/C++ compiler, GNU make, patch,
curl or wget, xz, and the GMP/MPFR/MPC development libraries
(e.g. ``libgmp-dev libmpfr-dev libmpc-dev`` on Debian).

Clone this repository using::

 git clone https://github.com/MaxKellermann/cegcc-build
 cd cegcc-build
 git submodule update --init mingw w32api

To build::

 mkdir /tmp/cegcc-output
 cd /tmp/cegcc-output
 $OLDPWD/build.sh --prefix=/where/to/install

If you won't specify `--prefix`, it will install to
``/opt/cegcc``

A CMake toolchain file is installed as
``<prefix>/share/cmake/arm-mingw32ce.cmake``::

 cmake -DCMAKE_TOOLCHAIN_FILE=/opt/cegcc/share/cmake/arm-mingw32ce.cmake ...

It finds libraries installed into ``<prefix>/arm-mingw32ce`` and runs
pkg-config with ``--static`` on ``<prefix>/arm-mingw32ce/lib/pkgconfig``.

The default CPU is arm7tdmi (ARMv4T).  For devices without the BX
instruction (pure ARMv4, e.g. StrongARM SA-1100), pass
``--with-cpu=strongarm`` to the GCC configure step.

To update afterwards::

 git pull
 git submodule update
 cd /tmp/cegcc-output
 $OLDPWD/build.sh --prefix=/where/to/install

(After update, to get 100% clean-room, you may want to rebuild
everything from scratch.  Downloaded tarballs are kept in the ``dl/``
subdirectory of the build directory; patched sources are unpacked
below ``src/`` and are re-created automatically whenever they are
missing.)
