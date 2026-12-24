pkgname=nirmala-kernel
pkgver=0.9
pkgrel=1
pkgdesc="NirmalaSYS kernel image"
depends=""
source="dist/nirmala-kernel-0.9-r1.tar.gz"
sha256="22b264beb7d3c101bf3291e8fc92fa25ac8590020fad8335f80614f98571ddb6"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
