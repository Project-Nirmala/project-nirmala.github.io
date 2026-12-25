pkgname=awk-bin
pkgver=0.9
pkgrel=49
pkgdesc="The awk language"
depends="nirmala-libc"
source="dist/awk-bin-0.9-r49.tar.gz"
sha256="e003d122d2e279ebef9168efa2a1ce94152e0749332cc6c33659239269b7024d"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
