pkgname=libiconv
pkgver=1.19
pkgrel=1
pkgdesc="GNU character set conversion library (static)"
depends="devel"
source="https://ftp.gnu.org/gnu/libiconv/libiconv-1.19.tar.gz dist/libiconv-patches-1.tar.gz"
sha256="88dd96a8c0464eca144fc791ae60cd31cd8ee78321e67397e25fc095c4a19aa6 4c91ce19676c01207469fc9b1de443b5423bb9b8f928c95dce7c0630a8842182"

build() {
    cd "$srcdir/libiconv-1.19"

    python3 "$srcdir/libiconv-patches/apply.py" "$PWD"

    CC=cc AR=ar RANLIB=ranlib ./configure \
        --build=x86_64-unknown-elf \
        --prefix=/usr \
        --disable-nls \
        --disable-shared \
        --enable-static

    nirmake
}

package() {
    cd "$srcdir/libiconv-1.19"

    nirmake install DESTDIR="$pkgdir"
}
