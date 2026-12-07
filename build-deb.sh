sh run.sh env MAKE='make -j5' ./build-system/build-dependencies/build-dependencies.sh xigen
sh run.sh env MAKE='make -j5' ./build-system/build-dependencies/build-dependencies.sh miniupnpc
sh run.sh ./build.sh gen-libximc-sources
sh run.sh mkdir -p config
#sh run.sh env BASEDIR=/work PACKAGE_EXTRA_CONFIGURE="--without-java --disable-doxygen-pdf --without-xiwrapper --with-miniupnpc=/work/deps/miniupnpc" dpkg-buildpackage -b -uc -us
sh run.sh env PACKAGE_EXTRA_CONFIGURE="--without-java --without-docs --without-xiwrapper --with-miniupnpc=/work/deps/miniupnpc" dpkg-buildpackage -b -uc -us
