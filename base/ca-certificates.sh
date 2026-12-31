pkgname=ca-certificates
pkgver=0.1
pkgrel=67
pkgdesc="Trusted root certificates"
depends=""
source="dist/ca-certificates-0.1-r67.tar.gz"
sha256="a6f207fae919a9ebac166fb3ae89c067d75f226b365ba6455a7ba107b9a7abdf"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
