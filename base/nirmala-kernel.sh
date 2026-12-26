pkgname=nirmala-kernel
pkgver=0.9
pkgrel=51
pkgdesc="NirmalaSYS kernel image"
depends=""
source="dist/nirmala-kernel-0.9-r51.tar.gz"
sha256="6da3e810e5368c888708e9821fb1ddfd4e6eb395a24d6a64a69ed8cc83800bb4"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
