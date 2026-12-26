pkgname=nirmala-core
pkgver=0.9
pkgrel=51
pkgdesc="Nirmala system programs, init and login"
depends="nirmala-libc"
source="dist/nirmala-core-0.9-r51.tar.gz"
sha256="46cf4a56b2d5d19658189e7d4596cfc95ac0648d4cfba554e9d61fbc4e244d8e"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
