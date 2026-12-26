pkgname=dash-bin
pkgver=0.9
pkgrel=51
pkgdesc="The dash shell"
depends="nirmala-libc"
source="dist/dash-bin-0.9-r51.tar.gz"
sha256="2c58ef17e58d7cac71f159a296d55b213b64b290f8b55290b42df11d8f35e3cc"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
