pkgname=curl-bin
pkgver=0.1
pkgrel=72
pkgdesc="curl with BearSSL"
depends="nirmala-libc ca-certificates"
source="dist/curl-bin-0.1-r72.tar.gz"
sha256="bec4158a4e8d68b8d148858d53aa2aca206fc0ac669860a0abf00cde4d5f5368"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
