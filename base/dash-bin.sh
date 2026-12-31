pkgname=dash-bin
pkgver=0.1
pkgrel=70
pkgdesc="The dash shell"
depends="nirmala-libc"
source="dist/dash-bin-0.1-r70.tar.gz"
sha256="d5e2c0e14d8cd9f2aedef28bec83423136236b444a043a799652fa573ebe9aa7"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
