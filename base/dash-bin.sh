pkgname=dash-bin
pkgver=0.1
pkgrel=72
pkgdesc="The dash shell"
depends="nirmala-libc"
source="dist/dash-bin-0.1-r72.tar.gz"
sha256="a92d96aa622a234ebcb88718a105861b50f4aedc5d9c91ef7f2c357574ccad90"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
