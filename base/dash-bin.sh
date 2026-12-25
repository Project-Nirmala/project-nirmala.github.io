pkgname=dash-bin
pkgver=0.9
pkgrel=49
pkgdesc="The dash shell"
depends="nirmala-libc"
source="dist/dash-bin-0.9-r49.tar.gz"
sha256="13b0a06b12542e18b126de68a401461e81fd2405c2831c894eef92a9908ff631"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
