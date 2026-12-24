pkgname=limine
pkgver=0.9
pkgrel=47
pkgdesc="Limine UEFI boot loader"
depends=""
source="dist/limine-0.9-r47.tar.gz"
sha256="a64553d4113421636b9b02f15e10f72d4f171ac6ca21af9d4873994291af473b"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
