pkgname=nirmala-libc
pkgver=0.1
pkgrel=73
pkgdesc="C library, dynamic linker, headers and startup files"
depends="nirmala-base"
source="dist/nirmala-libc-0.1-r73.tar.gz"
sha256="dc53b024202e258ec34cd78ebdc48c5c7947cac4c4015aef71ee4811c137830c"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
