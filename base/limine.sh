pkgname=limine
pkgver=0.9
pkgrel=35
pkgdesc="Limine UEFI boot loader"
depends=""
source="dist/limine-0.9-r35.tar.gz"
sha256="923bfb081e6bb00ac82db7a13af26a7585fd5b615910c4a77d57d97fe2b180f7"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
