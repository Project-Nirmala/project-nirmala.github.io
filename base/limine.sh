pkgname=limine
pkgver=0.9
pkgrel=49
pkgdesc="Limine UEFI boot loader"
depends=""
source="dist/limine-0.9-r49.tar.gz"
sha256="0aab0e564bc8c15165e41b6cd308c9047a03969831768c15efaf97806c7e5861"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
