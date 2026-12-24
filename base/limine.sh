pkgname=limine
pkgver=0.9
pkgrel=1
pkgdesc="Limine UEFI boot loader"
depends=""
source="dist/limine-0.9-r1.tar.gz"
sha256="cf5769ce57b86d806b7ceefc062eb7e6fad522dd0a277ea314346b6da8697e65"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
