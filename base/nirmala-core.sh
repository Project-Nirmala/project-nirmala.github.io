pkgname=nirmala-core
pkgver=0.9
pkgrel=35
pkgdesc="Nirmala system programs, init and login"
depends="nirmala-libc"
source="dist/nirmala-core-0.9-r35.tar.gz"
sha256="97aa3788a6e3cb7cc9896c60e50a75aa846d6f025a6d19de5ef324c60cd246ed"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
