pkgname=nirmala-base
pkgver=0.9
pkgrel=44
pkgdesc="Base directories, configuration and documentation"
depends=""
source="dist/nirmala-base-0.9-r44.tar.gz"
sha256="d1e769499adf3d4cef7ee8b98f269d87fe93cd1baeca1341275285c50dc54a17"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
