pkgname=nirmala-kernel
pkgver=0.1
pkgrel=66
pkgdesc="NirmalaSYS kernel image"
depends=""
source="dist/nirmala-kernel-0.1-r66.tar.gz"
sha256="ff3800a6b08853dc9060e6f754c081809b31e46e2e323acf12df2d5c33e68748"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
