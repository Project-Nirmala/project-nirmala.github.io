pkgname=curl-bin
pkgver=0.9
pkgrel=34
pkgdesc="curl with BearSSL"
depends="nirmala-libc ca-certificates"
source="dist/curl-bin-0.9-r34.tar.gz"
sha256="938d29e7d1254221c1eeab3e623a64f87928e6873bce7a7cc6144fe8ec8b4549"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
