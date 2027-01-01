pkgname=nirmala-base
pkgver=0.1
pkgrel=72
pkgdesc="Base directories, configuration and documentation"
depends=""
source="dist/nirmala-base-0.1-r72.tar.gz"
sha256="ee83b604aafe4c31be0e3df2caefb15e932a808b4269e372843bd6d35a0a65df"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
