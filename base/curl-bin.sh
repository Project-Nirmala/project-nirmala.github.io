pkgname=curl-bin
pkgver=0.9
pkgrel=34
pkgdesc="curl with BearSSL"
depends="nirmala-libc ca-certificates"
source="dist/curl-bin-0.9-r34.tar.gz"
sha256="b8d08de8889e237cf56823672dbd89c5208c49be5fca13f120a3427a2b7de729"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
