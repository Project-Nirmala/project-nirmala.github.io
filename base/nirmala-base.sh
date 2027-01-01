pkgname=nirmala-base
pkgver=0.1
pkgrel=72
pkgdesc="Base directories, configuration and documentation"
depends=""
source="dist/nirmala-base-0.1-r72.tar.gz"
sha256="7adc03f90a0bb45232aaac6d6f9433075943e9c64f32e54a2d4e016d72cf09b8"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
