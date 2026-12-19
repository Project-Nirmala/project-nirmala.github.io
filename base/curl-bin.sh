pkgname=curl-bin
pkgver=0.9
pkgrel=34
pkgdesc="curl with BearSSL"
depends="nirmala-libc ca-certificates"
source="dist/curl-bin-0.9-r34.tar.gz"
sha256="4136c564c444ea2d36bbb1b71e61cf094ce6074332b3f64329890cc1613b0d6a"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
