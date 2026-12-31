pkgname=curl-bin
pkgver=0.1
pkgrel=68
pkgdesc="curl with BearSSL"
depends="nirmala-libc ca-certificates"
source="dist/curl-bin-0.1-r68.tar.gz"
sha256="470264c93488ad5e3914eec3d457fff2c7754d4e11f254835e8344d81cdc46d4"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
