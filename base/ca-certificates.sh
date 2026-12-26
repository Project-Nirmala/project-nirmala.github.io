pkgname=ca-certificates
pkgver=0.9
pkgrel=51
pkgdesc="Trusted root certificates"
depends=""
source="dist/ca-certificates-0.9-r51.tar.gz"
sha256="d5539cbbc113e09e80b51d4af566b211325cfe94a5d138e438833fef2834f24f"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
