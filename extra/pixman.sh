pkgname=pixman
pkgver=0.38.4
pkgrel=1
pkgdesc="Low-level pixel manipulation library (static)"
depends="devel"
source="https://cairographics.org/releases/pixman-0.38.4.tar.gz"
sha256="da66d6fd6e40aee70f7bd02e4f8f76fc3f006ec879d346bae6a723025cfbdde7"

build() {
    cd "$srcdir/pixman-0.38.4"

    CC=cc AR=ar RANLIB=ranlib ./configure \
        --build=x86_64-unknown-elf \
        --prefix=/usr \
        --disable-shared \
        --enable-static

    nirmake SUBDIRS=pixman
}

package() {
    cd "$srcdir/pixman-0.38.4"

    nirmake SUBDIRS=pixman install DESTDIR="$pkgdir"
}
