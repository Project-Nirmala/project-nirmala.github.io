pkgname=limine
pkgver=0.9
pkgrel=36
pkgdesc="Limine UEFI boot loader"
depends=""
source="dist/limine-0.9-r36.tar.gz"
sha256="dfa736dbeefa924997efb9015b8c15a3575d16a7d5341e97fe7ab7b6ce6bfdcf"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
