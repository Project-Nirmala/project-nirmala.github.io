pkgname=nirmala-core
pkgver=0.1
pkgrel=62
pkgdesc="Nirmala system programs, init and login"
depends="nirmala-libc"
source="dist/nirmala-core-0.1-r62.tar.gz"
sha256="34aa7cc3d52ef4b29fc6c13685b1e2969381f4b020c18a6720bf460b21475cbf"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
