pkgname=curl-bin
pkgver=0.9
pkgrel=43
pkgdesc="curl with BearSSL"
depends="nirmala-libc ca-certificates"
source="dist/curl-bin-0.9-r43.tar.gz"
sha256="ab5dfb12ae83d211c85843cdefd73c478ebef0e858fdb9026dd68457ad6eb140"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
