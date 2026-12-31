pkgname=limine
pkgver=0.1
pkgrel=71
pkgdesc="Limine UEFI boot loader"
depends=""
source="dist/limine-0.1-r71.tar.gz"
sha256="a4408ab454896cd2a87bd3372116545b3a9a3a53ecd1210a2b0fdd96d9343599"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
