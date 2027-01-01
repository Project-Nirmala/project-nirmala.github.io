pkgname=dash-bin
pkgver=0.1
pkgrel=73
pkgdesc="The dash shell"
depends="nirmala-libc"
source="dist/dash-bin-0.1-r73.tar.gz"
sha256="3f5e7134d68459ca2502cfcbbe68e1a15197e31d9b165498cbee14faee83e1f4"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
