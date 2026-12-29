pkgname=nirmala-libc
pkgver=0.1
pkgrel=63
pkgdesc="C library, dynamic linker, headers and startup files"
depends="nirmala-base"
source="dist/nirmala-libc-0.1-r63.tar.gz"
sha256="b4b2adcc1f33cc2d93130ba35eb86d40db20e2a02216d8228efa65b650f79b16"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
