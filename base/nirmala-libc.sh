pkgname=nirmala-libc
pkgver=0.9
pkgrel=1
pkgdesc="C library, dynamic linker, headers and startup files"
depends="nirmala-base"
source="dist/nirmala-libc-0.9-r1.tar.gz"
sha256="097e9249e4da0b208ca8528f777a080259f05bf9e3fd0c78ae9b40c7eaba3df8"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
