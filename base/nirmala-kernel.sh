pkgname=nirmala-kernel
pkgver=0.9
pkgrel=34
pkgdesc="NirmalaSYS kernel image"
depends=""
source="dist/nirmala-kernel-0.9-r34.tar.gz"
sha256="893d1ada2e4837fa5109a0c854d2f66c682dc8d748e6df478ac8d930469bc8fd"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
