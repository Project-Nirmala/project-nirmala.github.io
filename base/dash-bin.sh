pkgname=dash-bin
pkgver=0.9
pkgrel=1
pkgdesc="The dash shell"
depends="nirmala-libc"
source="dist/dash-bin-0.9-r1.tar.gz"
sha256="a35d11ee6984152ba23343ba69ef7b22af9db1eb23c2090191c0c43c2091be79"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
