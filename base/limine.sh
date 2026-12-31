pkgname=limine
pkgver=0.1
pkgrel=66
pkgdesc="Limine UEFI boot loader"
depends=""
source="dist/limine-0.1-r66.tar.gz"
sha256="82f8f9b919e97268cb54f8001eaff5980b56033444cb1fa60932d726db698ac9"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
