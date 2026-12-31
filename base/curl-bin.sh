pkgname=curl-bin
pkgver=0.1
pkgrel=72
pkgdesc="curl with BearSSL"
depends="nirmala-libc ca-certificates"
source="dist/curl-bin-0.1-r72.tar.gz"
sha256="5b2d1ab80686c3e20df8083c16df88b94e776a5f024dbcbffa63cb3ecc0c5896"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
