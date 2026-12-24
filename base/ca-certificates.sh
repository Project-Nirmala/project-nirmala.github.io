pkgname=ca-certificates
pkgver=0.9
pkgrel=47
pkgdesc="Trusted root certificates"
depends=""
source="dist/ca-certificates-0.9-r47.tar.gz"
sha256="63981ecba3a93440ab2aea3436d3182568ee13522d7ad22f23b054d3b16cf64c"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
