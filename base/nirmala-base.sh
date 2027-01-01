pkgname=nirmala-base
pkgver=0.1
pkgrel=73
pkgdesc="Base directories, configuration and documentation"
depends=""
source="dist/nirmala-base-0.1-r73.tar.gz"
sha256="60810368ca3dad15746c778c75abfba0df27b12349db9b20d787debd2be9c624"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
