pkgname=awk-bin
pkgver=0.9
pkgrel=51
pkgdesc="The awk language"
depends="nirmala-libc"
source="dist/awk-bin-0.9-r51.tar.gz"
sha256="b464d3128cf075c086b0cefd3253413e7405a4e9e8e5a3b94db9f6d08a6a61d2"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
