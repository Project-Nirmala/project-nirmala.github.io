pkgname=nirmala-base
pkgver=0.9
pkgrel=49
pkgdesc="Base directories, configuration and documentation"
depends=""
source="dist/nirmala-base-0.9-r49.tar.gz"
sha256="f626836850e990546f62019b13f83ca5746279509a29ee87f6c6c2c74a4601fb"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
