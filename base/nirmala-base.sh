pkgname=nirmala-base
pkgver=0.9
pkgrel=43
pkgdesc="Base directories, configuration and documentation"
depends=""
source="dist/nirmala-base-0.9-r43.tar.gz"
sha256="881c34bef30e75a7c6cc9649a4aa02580f2b84368a8a637271bbe0171a6d2f78"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
