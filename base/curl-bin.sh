pkgname=curl-bin
pkgver=0.1
pkgrel=73
pkgdesc="curl with BearSSL"
depends="nirmala-libc ca-certificates"
source="dist/curl-bin-0.1-r73.tar.gz"
sha256="262557f00e1ba7f7ee0d5017d219ae03a99b00f43d9e1d7376079d56515b5d0a"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
