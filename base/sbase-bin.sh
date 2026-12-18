pkgname=sbase-bin
pkgver=0.9
pkgrel=33
pkgdesc="Portable Unix tools (sbase)"
depends="nirmala-libc"
source="dist/sbase-bin-0.9-r33.tar.gz"
sha256="3287e23d3a04ab1d824ca971ebea3587d744a88c738d902eb65c3da56304ae0a"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
