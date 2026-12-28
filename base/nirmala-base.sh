pkgname=nirmala-base
pkgver=0.1
pkgrel=62
pkgdesc="Base directories, configuration and documentation"
depends=""
source="dist/nirmala-base-0.1-r62.tar.gz"
sha256="ee2055675b7873426cca504f52db4fa8f6b2b38d9245b9f5974e44caec23dc9d"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
