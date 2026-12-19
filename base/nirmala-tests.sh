pkgname=nirmala-tests
pkgver=0.9
pkgrel=34
pkgdesc="Self tests and examples"
depends="nirmala-libc"
source="dist/nirmala-tests-0.9-r34.tar.gz"
sha256="aab9a6d6c418ea4ea38ebe34383397f0ab9bd9d573bb09a1769fe6ef428b0dae"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
