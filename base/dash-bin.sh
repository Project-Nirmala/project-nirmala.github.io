pkgname=dash-bin
pkgver=0.1
pkgrel=72
pkgdesc="The dash shell"
depends="nirmala-libc"
source="dist/dash-bin-0.1-r72.tar.gz"
sha256="e17cd8a0ef91e4118394a8739878b5c5fe7cf6924a650f97c1f56992cc22f542"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
