pkgname=ca-certificates
pkgver=0.9
pkgrel=36
pkgdesc="Trusted root certificates"
depends=""
source="dist/ca-certificates-0.9-r36.tar.gz"
sha256="79392453517fb3dde2697eee8abaf65d1a7d7134276421c032cd86f58c46ae3a"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
