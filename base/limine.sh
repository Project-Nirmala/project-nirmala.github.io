pkgname=limine
pkgver=0.9
pkgrel=34
pkgdesc="Limine UEFI boot loader"
depends=""
source="dist/limine-0.9-r34.tar.gz"
sha256="791b3e61abfca8f183cb6885ebbe43faf7c075503e478a2870c112627af178e1"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
