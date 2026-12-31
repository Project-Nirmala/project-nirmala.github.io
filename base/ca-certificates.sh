pkgname=ca-certificates
pkgver=0.1
pkgrel=71
pkgdesc="Trusted root certificates"
depends=""
source="dist/ca-certificates-0.1-r71.tar.gz"
sha256="b4405d8dbb5855958cfa616608ef95f4e2daa0dfe05094ea313e9cb7941175dd"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
