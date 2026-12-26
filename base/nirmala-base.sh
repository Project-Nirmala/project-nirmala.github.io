pkgname=nirmala-base
pkgver=0.9
pkgrel=49
pkgdesc="Base directories, configuration and documentation"
depends=""
source="dist/nirmala-base-0.9-r49.tar.gz"
sha256="671009ddabb34dae0a23750dd0b22e45ed4555459ab10888cc33e681e1cc5895"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
