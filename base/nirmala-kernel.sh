pkgname=nirmala-kernel
pkgver=0.1
pkgrel=70
pkgdesc="NirmalaSYS kernel image"
depends=""
source="dist/nirmala-kernel-0.1-r70.tar.gz"
sha256="d14f0891d4aa9b6dc2bef76464a77e2eef74aa3cf948198028777823e3fd52ea"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
