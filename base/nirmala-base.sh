pkgname=nirmala-base
pkgver=0.9
pkgrel=51
pkgdesc="Base directories, configuration and documentation"
depends=""
source="dist/nirmala-base-0.9-r51.tar.gz"
sha256="06ea768a674af7d4b6b18d675e0673bcf89e74bd1a2f110760a1c4f8d358e59c"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
