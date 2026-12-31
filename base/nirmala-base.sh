pkgname=nirmala-base
pkgver=0.1
pkgrel=72
pkgdesc="Base directories, configuration and documentation"
depends=""
source="dist/nirmala-base-0.1-r72.tar.gz"
sha256="9b65717510bdb6052f441a114001fd19c2ee4e7b79ecf51e549450ffa9385797"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
