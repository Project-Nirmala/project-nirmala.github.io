pkgname=nirmala-kernel
pkgver=0.9
pkgrel=49
pkgdesc="NirmalaSYS kernel image"
depends=""
source="dist/nirmala-kernel-0.9-r49.tar.gz"
sha256="5d8de64e3c4b695088950915c1866e27459f6705ccf3187bef41b198fe274fa2"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
