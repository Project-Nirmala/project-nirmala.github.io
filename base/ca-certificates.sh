pkgname=ca-certificates
pkgver=0.9
pkgrel=1
pkgdesc="Trusted root certificates"
depends=""
source="dist/ca-certificates-0.9-r1.tar.gz"
sha256="dc523c9f99e44405048e171fd3cf4604d52df84af9068d4ad15a76608f6100e2"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
