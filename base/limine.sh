pkgname=limine
pkgver=0.9
pkgrel=61
pkgdesc="Limine UEFI boot loader"
depends=""
source="dist/limine-0.9-r61.tar.gz"
sha256="a4d6dd3e1a5d2be91eb7235002dbbb6d23537c13827ed5540f146b0a507786f1"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
