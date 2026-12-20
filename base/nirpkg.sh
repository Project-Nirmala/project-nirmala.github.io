pkgname=nirpkg
pkgver=0.9
pkgrel=35
pkgdesc="The Nirmala package manager"
depends="dash-bin curl-bin ca-certificates gzip-bin sbase-bin"
source="dist/nirpkg-0.9-r35.tar.gz"
sha256="a52fd44e441399812037e113bf38d77a1164fef2be13be440b16ad353b7ec5a0"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
