pkgname=awk-bin
pkgver=0.9
pkgrel=47
pkgdesc="The awk language"
depends="nirmala-libc"
source="dist/awk-bin-0.9-r47.tar.gz"
sha256="40aea195e9cf6869a90868f771d2b14ee784048fef803051722d6127b4d0c617"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
