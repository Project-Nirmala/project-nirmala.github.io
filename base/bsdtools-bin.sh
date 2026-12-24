pkgname=bsdtools-bin
pkgver=0.9
pkgrel=1
pkgdesc="diff, patch and other BSD tools"
depends="nirmala-libc"
source="dist/bsdtools-bin-0.9-r1.tar.gz"
sha256="d4444b64f1ddc2290f68dddd0c482c2e9f38f3c49d6c6c2dfe0fbaeeeaaa07ae"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
