pkgname=curl-bin
pkgver=0.9
pkgrel=43
pkgdesc="curl with BearSSL"
depends="nirmala-libc ca-certificates"
source="dist/curl-bin-0.9-r43.tar.gz"
sha256="9443b1079d12d8ae871d94888a1bcfb5c77fbe8e8aa0b67d74590fc5357d97dd"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
