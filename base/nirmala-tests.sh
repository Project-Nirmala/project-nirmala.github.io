pkgname=nirmala-tests
pkgver=0.9
pkgrel=47
pkgdesc="Self tests and examples"
depends="nirmala-libc"
source="dist/nirmala-tests-0.9-r47.tar.gz"
sha256="07aed3559e8bac017f70eb10d1aebaf5e5496eb58f64c19a3c182452058cd356"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
