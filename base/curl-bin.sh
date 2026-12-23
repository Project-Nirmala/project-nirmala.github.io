pkgname=curl-bin
pkgver=0.9
pkgrel=44
pkgdesc="curl with BearSSL"
depends="nirmala-libc ca-certificates"
source="dist/curl-bin-0.9-r44.tar.gz"
sha256="eec156a1a9c84812d027d9a26e40103cbb5472f51b1237c6befa9e0a5469cdfc"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
