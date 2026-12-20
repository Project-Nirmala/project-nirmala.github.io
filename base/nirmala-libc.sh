pkgname=nirmala-libc
pkgver=0.9
pkgrel=36
pkgdesc="C library, dynamic linker, headers and startup files"
depends="nirmala-base"
source="dist/nirmala-libc-0.9-r36.tar.gz"
sha256="52b7c4c86a321c941c778edf1dd29d2bfe960d020125709f7c9a7484ca96f8e0"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
