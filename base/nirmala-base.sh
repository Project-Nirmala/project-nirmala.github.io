pkgname=nirmala-base
pkgver=0.9
pkgrel=36
pkgdesc="Base directories, configuration and documentation"
depends=""
source="dist/nirmala-base-0.9-r36.tar.gz"
sha256="1e5ef8a97255035e3fd5ab88821f568623471917ee70120ffe74306692cecd2d"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
