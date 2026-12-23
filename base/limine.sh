pkgname=limine
pkgver=0.9
pkgrel=44
pkgdesc="Limine UEFI boot loader"
depends=""
source="dist/limine-0.9-r44.tar.gz"
sha256="30b3490a556dd3050826d691999f0a4aa3aa3c2bc5800b007bae1729e4b02358"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
