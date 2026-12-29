pkgname=curl-bin
pkgver=0.1
pkgrel=64
pkgdesc="curl with BearSSL"
depends="nirmala-libc ca-certificates"
source="dist/curl-bin-0.1-r64.tar.gz"
sha256="8bb0431d5e9bba2869160871168720cc1279fd42b8de604255bc16992fefb4f5"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
