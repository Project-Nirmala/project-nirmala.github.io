pkgname=dash-bin
pkgver=0.1
pkgrel=72
pkgdesc="The dash shell"
depends="nirmala-libc"
source="dist/dash-bin-0.1-r72.tar.gz"
sha256="27c361aaea24cc6734baa7b158560fb3613c8f5d52bd679125261c25651bac80"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
