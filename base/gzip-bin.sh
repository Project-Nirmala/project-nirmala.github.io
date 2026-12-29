pkgname=gzip-bin
pkgver=0.1
pkgrel=63
pkgdesc="gzip, gunzip and zcat"
depends="nirmala-libc"
source="dist/gzip-bin-0.1-r63.tar.gz"
sha256="e41bcac9c591d18b16129a86718ece5abd9d5da8d17d93e04f11653816dbdb49"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
