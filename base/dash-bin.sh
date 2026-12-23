pkgname=dash-bin
pkgver=0.9
pkgrel=44
pkgdesc="The dash shell"
depends="nirmala-libc"
source="dist/dash-bin-0.9-r44.tar.gz"
sha256="8c0c122d296ca69f12a1b32a145a2d0fc9cfda1325605695aca52073b14320ef"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
