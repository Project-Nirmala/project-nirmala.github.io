pkgname=nirmala-kernel
pkgver=0.9
pkgrel=36
pkgdesc="NirmalaSYS kernel image"
depends=""
source="dist/nirmala-kernel-0.9-r36.tar.gz"
sha256="2313bedba1c1f8940c9d1aabd44ec9d166facb56dbec79d3914f21b379abe522"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
