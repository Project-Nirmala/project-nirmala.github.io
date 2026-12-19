pkgname=awk-bin
pkgver=0.9
pkgrel=34
pkgdesc="The awk language"
depends="nirmala-libc"
source="dist/awk-bin-0.9-r34.tar.gz"
sha256="2d7a8292f4aa7f345820af07eb87e339c6bc7eb3c0777f9200686657de5abaa4"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
