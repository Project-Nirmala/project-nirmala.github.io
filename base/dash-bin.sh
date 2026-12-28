pkgname=dash-bin
pkgver=0.1
pkgrel=62
pkgdesc="The dash shell"
depends="nirmala-libc"
source="dist/dash-bin-0.1-r62.tar.gz"
sha256="7a4c783f6af7d7802f453a6acfab7a1886394ced5b643ff16c4c936502f60165"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
