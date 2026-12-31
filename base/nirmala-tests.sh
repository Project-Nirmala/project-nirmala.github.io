pkgname=nirmala-tests
pkgver=0.1
pkgrel=68
pkgdesc="Self tests and examples"
depends="nirmala-libc"
source="dist/nirmala-tests-0.1-r68.tar.gz"
sha256="6a4469910b5f00c9d3c36fd401ac0698ec31fa200c88756232449babd2d8e40f"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
