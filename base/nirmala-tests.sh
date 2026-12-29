pkgname=nirmala-tests
pkgver=0.1
pkgrel=63
pkgdesc="Self tests and examples"
depends="nirmala-libc"
source="dist/nirmala-tests-0.1-r63.tar.gz"
sha256="3d5144aff25c0b52fdd2cf39b18a7c7c240c5dea25b6c6f88dc91aa129deca3e"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
