pkgname=nirmala-libc
pkgver=0.1
pkgrel=62
pkgdesc="C library, dynamic linker, headers and startup files"
depends="nirmala-base"
source="dist/nirmala-libc-0.1-r62.tar.gz"
sha256="54904f3b4729ed7e03c778508baf69d39419fdca2a631b19a83ebdbe0dbda5b4"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
