pkgname=libffi
pkgver=3.4.8
pkgrel=1
pkgdesc="Foreign function interface library (static)"
depends="devel"
source="https://github.com/libffi/libffi/releases/download/v3.4.8/libffi-3.4.8.tar.gz dist/libffi-patches-1.tar.gz"
sha256="bc9842a18898bfacb0ed1252c4febcc7e78fa139fd27fdc7a3e30d9d9356119b a11ba4364eed291e0ba07c0fc065fd82ed7783d90a81c616c531203a2a8d327b"

build() {
    cd "$srcdir/libffi-3.4.8"

    python3 "$srcdir/libffi-patches/apply.py" "$PWD"

    CC=cc AR=ar RANLIB=ranlib ./configure \
        --build=x86_64-unknown-elf \
        --disable-builddir \
        --disable-dependency-tracking \
        --prefix=/usr \
        --disable-shared \
        --enable-static

    nirmake
}

package() {
    cd "$srcdir/libffi-3.4.8"

    nirmake install DESTDIR="$pkgdir"
}
