pkgname=nirmala-base
pkgver=0.9
pkgrel=61
pkgdesc="Base directories, configuration and documentation"
depends=""
source="dist/nirmala-base-0.9-r61.tar.gz"
sha256="7f33fed109b4d4d0c4273b5e06241ab98b68fb04025cb95c26c49082a491f336"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
