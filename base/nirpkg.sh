pkgname=nirpkg
pkgver=0.1
pkgrel=72
pkgdesc="The Nirmala package manager"
depends="dash-bin curl-bin ca-certificates gzip-bin bsdtools-bin"
source="dist/nirpkg-0.1-r72.tar.gz"
sha256="0aed6d2537955d97fd8cb62ad06377c5567d2ca70e1b019932e7352c687e7c36"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
