pkgname=curl-bin
pkgver=0.1
pkgrel=72
pkgdesc="curl with BearSSL"
depends="nirmala-libc ca-certificates"
source="dist/curl-bin-0.1-r72.tar.gz"
sha256="1a09057a7420329934eefb3cf16133c384d38536bff2cee9d314b51209e88b4d"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
