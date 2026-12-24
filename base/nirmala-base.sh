pkgname=nirmala-base
pkgver=0.9
pkgrel=1
pkgdesc="Base directories, configuration and documentation"
depends=""
source="dist/nirmala-base-0.9-r1.tar.gz"
sha256="e1a7734344787cf18f96f863d0e87dceb3582def991e12015e4f75acc3af942c"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
