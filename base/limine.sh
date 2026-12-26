pkgname=limine
pkgver=0.9
pkgrel=49
pkgdesc="Limine UEFI boot loader"
depends=""
source="dist/limine-0.9-r49.tar.gz"
sha256="3ffa03ec5067d5114b79bd64c69b07a9605fcb5a7c86b3da7fbd1198c8b3f603"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
