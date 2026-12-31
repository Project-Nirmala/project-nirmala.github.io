pkgname=nirmala-base
pkgver=0.1
pkgrel=67
pkgdesc="Base directories, configuration and documentation"
depends=""
source="dist/nirmala-base-0.1-r67.tar.gz"
sha256="d92674f19c03a182648496938e2d66bba699d5655306542de92468c5554b89fd"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
