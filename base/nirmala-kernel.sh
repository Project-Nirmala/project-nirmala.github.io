pkgname=nirmala-kernel
pkgver=0.1
pkgrel=68
pkgdesc="NirmalaSYS kernel image"
depends=""
source="dist/nirmala-kernel-0.1-r68.tar.gz"
sha256="f6821d2c766d2624a4ce50cd7397a555b13e119dca0c10efdb44b803c0655200"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
