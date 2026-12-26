pkgname=nirmala-kernel
pkgver=0.9
pkgrel=49
pkgdesc="NirmalaSYS kernel image"
depends=""
source="dist/nirmala-kernel-0.9-r49.tar.gz"
sha256="e61fe021bd58a13650ab5c632d83efd9426bed7ef0c3983c7d73461b0c6fd5aa"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
