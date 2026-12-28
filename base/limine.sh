pkgname=limine
pkgver=0.1
pkgrel=62
pkgdesc="Limine UEFI boot loader"
depends=""
source="dist/limine-0.1-r62.tar.gz"
sha256="07bef403bad2b306b68b1ca3f5e17a3722c0e737a6f08b44a5ad687572d02ac5"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
