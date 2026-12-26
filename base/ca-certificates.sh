pkgname=ca-certificates
pkgver=0.9
pkgrel=51
pkgdesc="Trusted root certificates"
depends=""
source="dist/ca-certificates-0.9-r51.tar.gz"
sha256="a3c8eae92a2a750559daf173c605643bd42727def4823050e4a6fefed4f8454a"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
