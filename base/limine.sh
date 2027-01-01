pkgname=limine
pkgver=0.1
pkgrel=72
pkgdesc="Limine UEFI boot loader"
depends=""
source="dist/limine-0.1-r72.tar.gz"
sha256="e51e61be816e0854f796aa1675294a1c89cef71b2092e6a9119283585992d093"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
