pkgname=curl-bin
pkgver=0.9
pkgrel=36
pkgdesc="curl with BearSSL"
depends="nirmala-libc ca-certificates"
source="dist/curl-bin-0.9-r36.tar.gz"
sha256="e22b4c31d749cdef133292f567744cb142a6cb3a92e695b81f4e724cc0a9ae62"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
