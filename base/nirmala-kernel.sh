pkgname=nirmala-kernel
pkgver=0.9
pkgrel=56
pkgdesc="NirmalaSYS kernel image"
depends=""
source="dist/nirmala-kernel-0.9-r56.tar.gz"
sha256="e08d8c2e8e3fcf3243bb8e970e8d7a42118e2fd6698652a6b7d0d4a50881aaa4"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
