pkgname=nirpkg
pkgver=0.9
pkgrel=1
pkgdesc="The Nirmala package manager"
depends="dash-bin curl-bin ca-certificates gzip-bin sbase-bin"
source="dist/nirpkg-0.9-r1.tar.gz"
sha256="8ea44aa25e59b01652f30dfba068013c800b79f96a78f4f1abdb2777880fd492"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
