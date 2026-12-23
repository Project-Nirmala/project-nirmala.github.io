pkgname=dash-bin
pkgver=0.9
pkgrel=43
pkgdesc="The dash shell"
depends="nirmala-libc"
source="dist/dash-bin-0.9-r43.tar.gz"
sha256="429d3e812d53198d227efcc2a78014edd83cdbf0dd54a926f5657c699eabfc93"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
