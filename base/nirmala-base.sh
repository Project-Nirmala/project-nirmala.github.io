pkgname=nirmala-base
pkgver=0.9
pkgrel=47
pkgdesc="Base directories, configuration and documentation"
depends=""
source="dist/nirmala-base-0.9-r47.tar.gz"
sha256="0a4c6abddf2f41d319cb1def8a59ea205a89ae304998132b0229d71efedb5c50"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
