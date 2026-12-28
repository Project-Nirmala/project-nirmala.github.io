pkgname=nirmala-kernel
pkgver=0.1
pkgrel=62
pkgdesc="NirmalaSYS kernel image"
depends=""
source="dist/nirmala-kernel-0.1-r62.tar.gz"
sha256="e269a584f1c75cb8ee06360ba8f0b502a9f3250e294380f87f89951cf4055e7f"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
