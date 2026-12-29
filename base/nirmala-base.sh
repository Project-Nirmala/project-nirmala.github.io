pkgname=nirmala-base
pkgver=0.1
pkgrel=63
pkgdesc="Base directories, configuration and documentation"
depends=""
source="dist/nirmala-base-0.1-r63.tar.gz"
sha256="dec9e2d1b0612630aeb790e8620bc3f18b04c0313427cbfe594181c54f9d2ea3"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
