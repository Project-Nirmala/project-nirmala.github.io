pkgname=limine
pkgver=0.9
pkgrel=51
pkgdesc="Limine UEFI boot loader"
depends=""
source="dist/limine-0.9-r51.tar.gz"
sha256="f25cd120d4c9a074ceb7b1d11e4c874b4305136804af99b751462923145127bd"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
