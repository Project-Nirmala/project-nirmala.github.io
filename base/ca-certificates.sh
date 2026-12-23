pkgname=ca-certificates
pkgver=0.9
pkgrel=43
pkgdesc="Trusted root certificates"
depends=""
source="dist/ca-certificates-0.9-r43.tar.gz"
sha256="06b6f385daa2777394669d3d0d96d86fb4b36b32d442a422c9c0e8a67352e67a"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
