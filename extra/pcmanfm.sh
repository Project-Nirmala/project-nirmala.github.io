pkgname=pcmanfm
pkgver=1.3.2
pkgrel=1
pkgdesc="PCManFM file manager with libfm and menu-cache (static)"
depends="pkgconf gtk3 eve-data"
source="dist/libfm-nirmala-1.3.2.tar.gz dist/menu-cache-nirmala-1.1.1.tar.gz dist/pcmanfm-nirmala-1.3.2.tar.gz"
sha256="9ac6704d1e29c52c0b69d9fd7cc3cb40579266b71b62c98108422e1b8012b037 d0f8fba7e0527bb3831b93562eb432e4d5cf432f7fa5cb469ea42fb92f43d6d3 ee6359854273b40fa45e00df75792238c12f09e159b9c00b1fe4175629af6736"

build() {
    flags="--prefix=/usr --sysconfdir=/etc --host=x86_64-pc-linux-musl --build=x86_64-pc-linux-gnu --disable-shared --enable-static"
    export CFLAGS="-g -O2 -std=gnu17 -Wno-error=incompatible-pointer-types" CC=cc PKG_CONFIG="pkg-config --static" stage="$srcdir/stage"
    find "$sysroot" -name "*.la" -delete

    cd "$srcdir"/libfm-*
    ./configure $flags --with-extra-only --with-gtk=no
    make
    make DESTDIR="$stage" install
    cp -R "$stage/usr/." "$sysroot/usr/"
    find "$sysroot" -name "*.la" -delete

    cd "$srcdir"/menu-cache-*
    ./configure $flags
    make
    make DESTDIR="$stage" install
    cp -R "$stage/usr/." "$sysroot/usr/"
    find "$sysroot" -name "*.la" -delete

    cd "$srcdir"/libfm-*
    make distclean
    ./configure $flags --with-gtk=3 --disable-exif --disable-udisks --disable-old-actions
    make pkglib_LTLIBRARIES=
    make pkglib_LTLIBRARIES= DESTDIR="$stage" install
    cp -R "$stage/usr/." "$sysroot/usr/"
    find "$sysroot" -name "*.la" -delete

    cd "$srcdir"/pcmanfm-*
    ./configure $flags --with-gtk=3
    make LIBS="$(pkg-config --static --libs libmenu-cache libfm-extra)"
}

package() {
    cd "$srcdir"/menu-cache-*
    make DESTDIR="$pkgdir" install
    cd "$srcdir"/libfm-*
    make pkglib_LTLIBRARIES= DESTDIR="$pkgdir" install
    cd "$srcdir"/pcmanfm-*
    make DESTDIR="$pkgdir" install
    strip "$pkgdir"/usr/bin/*
}
