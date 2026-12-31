pkgname=nirpkg
pkgver=0.1
pkgrel=67
pkgdesc="The Nirmala package manager"
depends="dash-bin curl-bin ca-certificates gzip-bin bsdtools-bin"
source="dist/nirpkg-0.1-r67.tar.gz"
sha256="94cd7d77ead7fcc28e41018e7ce6a3875c1ab811f63f202db90b53c162ee3435"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
