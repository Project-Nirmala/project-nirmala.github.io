pkgname=limine
pkgver=0.9
pkgrel=52
pkgdesc="Limine UEFI boot loader"
depends=""
source="dist/limine-0.9-r52.tar.gz"
sha256="f92ab69453f6a02d36daa382d5c54f60c80586e5eec71c4aebc66d91ad57765b"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
