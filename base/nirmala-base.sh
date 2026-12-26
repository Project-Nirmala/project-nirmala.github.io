pkgname=nirmala-base
pkgver=0.9
pkgrel=51
pkgdesc="Base directories, configuration and documentation"
depends=""
source="dist/nirmala-base-0.9-r51.tar.gz"
sha256="a9a445b5781ee16d682000ae1d06c68efe3583e5405236dfbd054be6c456e481"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
