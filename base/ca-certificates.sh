pkgname=ca-certificates
pkgver=0.9
pkgrel=51
pkgdesc="Trusted root certificates"
depends=""
source="dist/ca-certificates-0.9-r51.tar.gz"
sha256="1922034d86639adc450472cafe15beb4c4ea20d153e4624bf47817506f72ab2d"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
