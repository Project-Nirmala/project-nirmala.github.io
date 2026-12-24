pkgname=nirmala-kernel
pkgver=0.9
pkgrel=47
pkgdesc="NirmalaSYS kernel image"
depends=""
source="dist/nirmala-kernel-0.9-r47.tar.gz"
sha256="eb283a2f483e3dc784a41d9abb0d4e0f45514cbc05829c7bcf75b4f52d450782"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
