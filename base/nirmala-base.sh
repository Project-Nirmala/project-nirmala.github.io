pkgname=nirmala-base
pkgver=0.1
pkgrel=64
pkgdesc="Base directories, configuration and documentation"
depends=""
source="dist/nirmala-base-0.1-r64.tar.gz"
sha256="1a516cfa69f70ac71bd54d7fae96880ec86692792ad7553baa9e151fa9467b5f"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
