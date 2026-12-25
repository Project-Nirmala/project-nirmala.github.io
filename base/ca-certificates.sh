pkgname=ca-certificates
pkgver=0.9
pkgrel=47
pkgdesc="Trusted root certificates"
depends=""
source="dist/ca-certificates-0.9-r47.tar.gz"
sha256="31925039302a54d699a7f42e395fc080c7d42c439638d0062df77a3d5001dc22"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
