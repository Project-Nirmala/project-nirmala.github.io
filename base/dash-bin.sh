pkgname=dash-bin
pkgver=0.1
pkgrel=62
pkgdesc="The dash shell"
depends="nirmala-libc"
source="dist/dash-bin-0.1-r62.tar.gz"
sha256="a7ff7cb510686f9d3ec8c96488cbc72db2baf0b56e036a4ac0b3150848780a3c"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
