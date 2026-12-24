pkgname=nirmala-kernel
pkgver=0.9
pkgrel=1
pkgdesc="NirmalaSYS kernel image"
depends=""
source="dist/nirmala-kernel-0.9-r1.tar.gz"
sha256="c20e47ea73a425cf31cb0bbaeb1f574c91e5c85362fb5ed7a94d44b24125b8da"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
