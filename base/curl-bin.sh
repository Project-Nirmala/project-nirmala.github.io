pkgname=curl-bin
pkgver=0.1
pkgrel=66
pkgdesc="curl with BearSSL"
depends="nirmala-libc ca-certificates"
source="dist/curl-bin-0.1-r66.tar.gz"
sha256="7ed2865dd14f9e64916374324340b1292cda7c7b1a9bb347ac0172c9a5481cc7"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
