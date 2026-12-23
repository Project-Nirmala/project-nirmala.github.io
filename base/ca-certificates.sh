pkgname=ca-certificates
pkgver=0.9
pkgrel=43
pkgdesc="Trusted root certificates"
depends=""
source="dist/ca-certificates-0.9-r43.tar.gz"
sha256="0289c9725e475a7a4bb443175eada4e40f2109032f810ba080c95d70afabbdcd"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
