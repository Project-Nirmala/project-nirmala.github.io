pkgname=limine
pkgver=0.9
pkgrel=47
pkgdesc="Limine UEFI boot loader"
depends=""
source="dist/limine-0.9-r47.tar.gz"
sha256="d02890e317126a2a8b625676fa0daa5f1e494be1fc21ba62117cbdf9e90e9e6d"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
