pkgname=cairo
pkgver=1.16.0
pkgrel=1
pkgdesc="2D graphics library with image surfaces (static)"
depends="devel pixman glib freetype fontconfig libpng zlib"
source="https://cairographics.org/releases/cairo-1.16.0.tar.xz"
sha256="5e7b29b3f113ef870d1e3ecf8adf21f923396401604bda16d44be45e66052331"

build() {
    cd "$srcdir/cairo-1.16.0"

    CC=cc AR=ar RANLIB=ranlib PKG_CONFIG="pkg-config --static" ./configure \
        --build=x86_64-unknown-elf \
        --prefix=/usr \
        --disable-shared \
        --enable-static \
        --disable-xlib \
        --disable-xcb \
        --enable-pdf \
        --enable-ps \
        --enable-svg \
        --disable-script \
        --disable-gtk-doc \
        --disable-tests \
        --disable-trace \
        --enable-png \
        --enable-gobject --enable-ft --enable-fc

    sed 's/^SUBDIRS = .*/SUBDIRS = src util/' Makefile > Makefile.tmp
    cat Makefile.tmp > Makefile

    nirmake
}

package() {
    cd "$srcdir/cairo-1.16.0"

    nirmake install DESTDIR="$pkgdir"
}
