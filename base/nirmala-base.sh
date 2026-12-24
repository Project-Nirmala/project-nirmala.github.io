pkgname=nirmala-base
pkgver=0.9
pkgrel=1
pkgdesc="Base directories, configuration and documentation"
depends=""
source="dist/nirmala-base-0.9-r1.tar.gz"
sha256="911e90bf8365ab66dd8e28f8168706bcc2326432e7b9369a2fe54887c4cb5ef4"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
