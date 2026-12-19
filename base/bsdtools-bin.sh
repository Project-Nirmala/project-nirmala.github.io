pkgname=bsdtools-bin
pkgver=0.9
pkgrel=34
pkgdesc="diff, patch and other BSD tools"
depends="nirmala-libc"
source="dist/bsdtools-bin-0.9-r34.tar.gz"
sha256="b2a44f2e3ce18fd081f3fa8d0326228f09349e2b3b5361b68b5ec8ce9d63b799"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
