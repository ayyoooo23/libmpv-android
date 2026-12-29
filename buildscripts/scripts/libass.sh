#!/bin/bash -e

. ../../include/depinfo.sh
. ../../include/path.sh

if [ "$1" == "build" ]; then
	true
elif [ "$1" == "clean" ]; then
	rm -rf _build$ndk_suffix
	exit 0
else
	exit 255
fi

[ -f configure ] || ./autogen.sh

mkdir -p _build$ndk_suffix
cd _build$ndk_suffix

# mpvNova-libass: enable multi-threaded rendering. Cloning the font provider for the
# render threads is safe because our static fontconfig uses atomic refcounts.
../configure \
	--host=$ndk_triple --with-pic \
	--enable-static --disable-shared \
	--enable-libunibreak --enable-fontconfig \
	CPPFLAGS="-DASS_EVENT_THREADS -DASS_FONTCONFIG_ATOMIC_REFS=1"

make -j$cores
make DESTDIR="$prefix_dir" install
