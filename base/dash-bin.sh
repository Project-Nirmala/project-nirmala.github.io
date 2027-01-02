pkgname=dash-bin
pkgver=0.1
pkgrel=73
pkgdesc="The dash shell"
depends="nirmala-libc"
source="dist/dash-bin-0.1-r73.tar.gz"
sha256="1385b29e3465c1f9b83cf2367f742731dcfe537d39b508b1d313ab2baf9d459f"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
