pkgname=dash-bin
pkgver=0.9
pkgrel=51
pkgdesc="The dash shell"
depends="nirmala-libc"
source="dist/dash-bin-0.9-r51.tar.gz"
sha256="0a1f5ef7b710b2b0790b38cfe81b0967198bf777d7cf728ec2af8f48b2c3b0d9"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
