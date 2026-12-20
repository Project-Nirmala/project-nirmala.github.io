pkgname=curl-bin
pkgver=0.9
pkgrel=35
pkgdesc="curl with BearSSL"
depends="nirmala-libc ca-certificates"
source="dist/curl-bin-0.9-r35.tar.gz"
sha256="e4ba4c282a54a3b9454eaf66396ca2218aa5fa46da439f2c7817342934a08d33"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
