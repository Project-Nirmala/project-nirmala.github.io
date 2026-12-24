pkgname=limine
pkgver=0.9
pkgrel=1
pkgdesc="Limine UEFI boot loader"
depends=""
source="dist/limine-0.9-r1.tar.gz"
sha256="bc1984a4edd653c9fc937b2d6af266ce5f60c1f89102315b3a825920e874a257"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
