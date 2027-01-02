pkgname=limine
pkgver=0.1
pkgrel=73
pkgdesc="Limine UEFI boot loader"
depends=""
source="dist/limine-0.1-r73.tar.gz"
sha256="5b7fc347fcab11e956c7bcb44a36213d2a791c77c67ff516314afe943f274e10"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
