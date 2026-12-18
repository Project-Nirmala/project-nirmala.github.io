pkgname=curl-bin
pkgver=0.9
pkgrel=33
pkgdesc="curl with BearSSL"
depends="nirmala-libc ca-certificates"
source="dist/curl-bin-0.9-r33.tar.gz"
sha256="397740b333e6233f344e25632981a664874d4bff5b2c14d0f045cec10d4a4b0a"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
