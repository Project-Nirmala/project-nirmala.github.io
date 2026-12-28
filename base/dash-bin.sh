pkgname=dash-bin
pkgver=0.9
pkgrel=61
pkgdesc="The dash shell"
depends="nirmala-libc"
source="dist/dash-bin-0.9-r61.tar.gz"
sha256="12f33345fcebc1a8a2767c344f45998de6fe502e23860101d05a8744ff1d2452"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
