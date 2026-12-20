pkgname=nirmala-base
pkgver=0.9
pkgrel=36
pkgdesc="Base directories, configuration and documentation"
depends=""
source="dist/nirmala-base-0.9-r36.tar.gz"
sha256="d59636daab85ac9afb863d56c9fe3fe7b102400c624995885ac631720100c59a"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
