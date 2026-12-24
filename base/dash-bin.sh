pkgname=dash-bin
pkgver=0.9
pkgrel=1
pkgdesc="The dash shell"
depends="nirmala-libc"
source="dist/dash-bin-0.9-r1.tar.gz"
sha256="3526a5706e037d4bca6b8df91269a0e6d938685e547b9ed03a9ce73185b69e2c"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
