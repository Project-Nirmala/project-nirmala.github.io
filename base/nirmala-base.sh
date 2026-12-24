pkgname=nirmala-base
pkgver=0.9
pkgrel=47
pkgdesc="Base directories, configuration and documentation"
depends=""
source="dist/nirmala-base-0.9-r47.tar.gz"
sha256="0f412acb349d1169615850f0223cc9d99eb85ae680c52f2e5c73ae88eefdb929"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
