pkgname=nirmala-base
pkgver=0.9
pkgrel=44
pkgdesc="Base directories, configuration and documentation"
depends=""
source="dist/nirmala-base-0.9-r44.tar.gz"
sha256="bdd4a391a10469f67e2d3296b358af9d71837e764058d61c138939a574a30c85"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
