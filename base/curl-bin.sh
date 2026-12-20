pkgname=curl-bin
pkgver=0.9
pkgrel=36
pkgdesc="curl with BearSSL"
depends="nirmala-libc ca-certificates"
source="dist/curl-bin-0.9-r36.tar.gz"
sha256="586d9093e3c223cdce0b68f6fa9c31b069faf7df32e57bc0e46619b5c86ab79c"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
