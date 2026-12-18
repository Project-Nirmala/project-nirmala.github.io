pkgname=bsdtools-bin
pkgver=0.9
pkgrel=33
pkgdesc="diff, patch and other BSD tools"
depends="nirmala-libc"
source="dist/bsdtools-bin-0.9-r33.tar.gz"
sha256="c9b4d7dedaf2739af73fc9af17deefdfd9e3d0445a8492f7f87c57e71c7ddf15"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
