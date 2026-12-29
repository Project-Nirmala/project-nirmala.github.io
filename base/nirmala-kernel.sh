pkgname=nirmala-kernel
pkgver=0.1
pkgrel=64
pkgdesc="NirmalaSYS kernel image"
depends=""
source="dist/nirmala-kernel-0.1-r64.tar.gz"
sha256="0972e792a4ea37343c7d7873d07a0edc9610c3f72045c4004e8666373568ca84"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
