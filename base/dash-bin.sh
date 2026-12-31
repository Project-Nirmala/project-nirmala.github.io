pkgname=dash-bin
pkgver=0.1
pkgrel=71
pkgdesc="The dash shell"
depends="nirmala-libc"
source="dist/dash-bin-0.1-r71.tar.gz"
sha256="e7a145a90980daa1ced005f87daefe63e6ccd5041618cee30b3399dc5c688a64"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
