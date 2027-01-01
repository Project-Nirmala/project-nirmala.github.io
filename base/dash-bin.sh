pkgname=dash-bin
pkgver=0.1
pkgrel=72
pkgdesc="The dash shell"
depends="nirmala-libc"
source="dist/dash-bin-0.1-r72.tar.gz"
sha256="7cfc9b9a7aeb86f8de47d3adfd0cd0d25f1d02fa8f20672e73594bcfdeb6781c"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
