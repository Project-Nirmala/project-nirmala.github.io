pkgname=curl-bin
pkgver=0.9
pkgrel=49
pkgdesc="curl with BearSSL"
depends="nirmala-libc ca-certificates"
source="dist/curl-bin-0.9-r49.tar.gz"
sha256="990f68eb4e6fcd0bfc1288ab3ea689db0efbc75427e24c590a50fa0bd394e081"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
