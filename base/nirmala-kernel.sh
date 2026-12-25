pkgname=nirmala-kernel
pkgver=0.9
pkgrel=49
pkgdesc="NirmalaSYS kernel image"
depends=""
source="dist/nirmala-kernel-0.9-r49.tar.gz"
sha256="b4f3d267335690c20407f77fe54028b579652316929009bf591c04c4570075e5"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
