pkgname=nirmala-base
pkgver=0.1
pkgrel=68
pkgdesc="Base directories, configuration and documentation"
depends=""
source="dist/nirmala-base-0.1-r68.tar.gz"
sha256="c4320f61d4a532e2690765b837f8be24668adaca7e43d33b9e4b79e286d2f520"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
