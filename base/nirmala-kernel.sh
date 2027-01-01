pkgname=nirmala-kernel
pkgver=0.1
pkgrel=72
pkgdesc="NirmalaSYS kernel image"
depends=""
source="dist/nirmala-kernel-0.1-r72.tar.gz"
sha256="347bbe96d0450989b4918829b438754ad79decd5475502505cd28af9b0c68859"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
