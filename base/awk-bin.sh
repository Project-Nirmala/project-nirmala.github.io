pkgname=awk-bin
pkgver=0.9
pkgrel=51
pkgdesc="The awk language"
depends="nirmala-libc"
source="dist/awk-bin-0.9-r51.tar.gz"
sha256="e894ca0144df60333497cf3886efec700a2dc946d0e3df5b7cd542abf017156e"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
