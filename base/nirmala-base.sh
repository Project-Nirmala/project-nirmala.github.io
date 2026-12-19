pkgname=nirmala-base
pkgver=0.9
pkgrel=34
pkgdesc="Base directories, configuration and documentation"
depends=""
source="dist/nirmala-base-0.9-r34.tar.gz"
sha256="3c79940fbd97c8f7a0f2ff6cca492c242a387fdd216a16f90bfaadebc1e98362"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
