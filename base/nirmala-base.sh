pkgname=nirmala-base
pkgver=0.9
pkgrel=56
pkgdesc="Base directories, configuration and documentation"
depends=""
source="dist/nirmala-base-0.9-r56.tar.gz"
sha256="47b9f30caeee6f8d0aef402076f44b08fcc5c5a31b4b044c540cd66a9b339186"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
