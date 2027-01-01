pkgname=nirmala-core
pkgver=0.1
pkgrel=72
pkgdesc="Nirmala system programs, init and login"
depends="nirmala-libc"
source="dist/nirmala-core-0.1-r72.tar.gz"
sha256="bb3e0af971280911d48398f78eb0bcb2c5e4e8adefe2d5d412d3ad298ebb1950"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
