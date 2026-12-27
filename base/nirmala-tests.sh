pkgname=nirmala-tests
pkgver=0.9
pkgrel=56
pkgdesc="Self tests and examples"
depends="nirmala-libc"
source="dist/nirmala-tests-0.9-r56.tar.gz"
sha256="e9e301838ec8e5063ba4cbbcdcfc1187c514b022a06819966b3b91c6323f9106"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
