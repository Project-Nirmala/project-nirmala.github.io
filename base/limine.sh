pkgname=limine
pkgver=0.9
pkgrel=47
pkgdesc="Limine UEFI boot loader"
depends=""
source="dist/limine-0.9-r47.tar.gz"
sha256="b7e6969147eaf5bdc8460d241c8603a9d357d418b9b379a35967c99fa7b0cbbc"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
