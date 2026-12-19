pkgname=bsdtools-bin
pkgver=0.9
pkgrel=35
pkgdesc="diff, patch and other BSD tools"
depends="nirmala-libc"
source="dist/bsdtools-bin-0.9-r35.tar.gz"
sha256="7a80ce3c6ca58f7506d2d7a416f5b6a86d33c8a57b0360d7b304126be28adf2b"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
