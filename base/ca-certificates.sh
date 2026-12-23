pkgname=ca-certificates
pkgver=0.9
pkgrel=43
pkgdesc="Trusted root certificates"
depends=""
source="dist/ca-certificates-0.9-r43.tar.gz"
sha256="2e33c4ec0876d9ee6d03a2795dbbf0747e097ea9ac63ecd9d3e544792260c70a"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
