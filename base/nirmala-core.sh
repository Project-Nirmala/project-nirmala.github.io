pkgname=nirmala-core
pkgver=0.9
pkgrel=47
pkgdesc="Nirmala system programs, init and login"
depends="nirmala-libc"
source="dist/nirmala-core-0.9-r47.tar.gz"
sha256="38766044693c3906bf1ea68475b8e01f5ff51e4c798605548947d347eb29a79a"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
