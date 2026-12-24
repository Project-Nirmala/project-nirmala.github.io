pkgname=ca-certificates
pkgver=0.9
pkgrel=47
pkgdesc="Trusted root certificates"
depends=""
source="dist/ca-certificates-0.9-r47.tar.gz"
sha256="f4230e21ad92cd41b53fe4461777b35a2dd484565d5d8cfb082bd1346e58dcac"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
