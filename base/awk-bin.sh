pkgname=awk-bin
pkgver=0.9
pkgrel=33
pkgdesc="The awk language"
depends="nirmala-libc"
source="dist/awk-bin-0.9-r33.tar.gz"
sha256="f42726e93bb27da8c56759a1a04af305819f5a58b57f4780b9e7299a013ee8c2"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
