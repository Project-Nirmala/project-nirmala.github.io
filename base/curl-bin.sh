pkgname=curl-bin
pkgver=0.9
pkgrel=51
pkgdesc="curl with BearSSL"
depends="nirmala-libc ca-certificates"
source="dist/curl-bin-0.9-r51.tar.gz"
sha256="930422b7584fc431c857be1381303eb9e895f45ca49f0ebef427c1d64d5c08ac"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
