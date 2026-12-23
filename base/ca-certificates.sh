pkgname=ca-certificates
pkgver=0.9
pkgrel=44
pkgdesc="Trusted root certificates"
depends=""
source="dist/ca-certificates-0.9-r44.tar.gz"
sha256="388ab45d990d757e174612820c625af415c30174ce70a290e9e170c5221091c4"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
