pkgname=ca-certificates
pkgver=0.1
pkgrel=69
pkgdesc="Trusted root certificates"
depends=""
source="dist/ca-certificates-0.1-r69.tar.gz"
sha256="281399666cb62c134257d3aff6be769fb38137f4545c74111925992ff46adb04"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
