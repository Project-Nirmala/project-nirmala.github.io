pkgname=nirmala-kernel
pkgver=0.1
pkgrel=72
pkgdesc="NirmalaSYS kernel image"
depends=""
source="dist/nirmala-kernel-0.1-r72.tar.gz"
sha256="ff06570a9a9a8f72c3a466ef5a428d80f61f0d492e3a342f62d3b5869bea152a"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
