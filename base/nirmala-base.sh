pkgname=nirmala-base
pkgver=0.1
pkgrel=70
pkgdesc="Base directories, configuration and documentation"
depends=""
source="dist/nirmala-base-0.1-r70.tar.gz"
sha256="69efdd6aa50bee758e97b1b62183ee6993c980ad6df9a33ccabcff701facf63e"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
