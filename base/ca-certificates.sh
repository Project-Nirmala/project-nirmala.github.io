pkgname=ca-certificates
pkgver=0.1
pkgrel=66
pkgdesc="Trusted root certificates"
depends=""
source="dist/ca-certificates-0.1-r66.tar.gz"
sha256="2af05552f0f383bf269903e7b60314ce1265f87324929dc57c2de5b19e2da29a"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
