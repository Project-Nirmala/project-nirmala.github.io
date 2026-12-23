pkgname=dash-bin
pkgver=0.9
pkgrel=44
pkgdesc="The dash shell"
depends="nirmala-libc"
source="dist/dash-bin-0.9-r44.tar.gz"
sha256="d027fe4366dffc531b75e9fb3784236aa529b60616f7f52da6a4ea3dc7fff16b"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
