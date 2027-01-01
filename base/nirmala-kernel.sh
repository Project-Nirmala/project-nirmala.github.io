pkgname=nirmala-kernel
pkgver=0.1
pkgrel=72
pkgdesc="NirmalaSYS kernel image"
depends=""
source="dist/nirmala-kernel-0.1-r72.tar.gz"
sha256="59e95dacd840e5d87168685dabb85e6e42f7968361c8c943e247493e512fae93"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
