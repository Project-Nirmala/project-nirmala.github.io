pkgname=curl-bin
pkgver=0.9
pkgrel=47
pkgdesc="curl with BearSSL"
depends="nirmala-libc ca-certificates"
source="dist/curl-bin-0.9-r47.tar.gz"
sha256="f2af96ad01e5834ab4a70a607d7905a29a41dae11aed41ecf8dcec276898efa2"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
