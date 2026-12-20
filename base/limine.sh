pkgname=limine
pkgver=0.9
pkgrel=35
pkgdesc="Limine UEFI boot loader"
depends=""
source="dist/limine-0.9-r35.tar.gz"
sha256="a786c790279bb057db5ab26300be601d638f291ed72865045836400574edc71e"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
