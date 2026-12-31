pkgname=limine
pkgver=0.1
pkgrel=70
pkgdesc="Limine UEFI boot loader"
depends=""
source="dist/limine-0.1-r70.tar.gz"
sha256="eb79b0b390fb4ed86ef9463e2c1c973fc24204b22b15f0d5af4ace82b7bc7970"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
