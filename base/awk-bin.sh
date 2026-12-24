pkgname=awk-bin
pkgver=0.9
pkgrel=47
pkgdesc="The awk language"
depends="nirmala-libc"
source="dist/awk-bin-0.9-r47.tar.gz"
sha256="2c55efe6eca23f498e599617b35ebdeabe307d8010e3cbd150eb6a110ede92c4"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
