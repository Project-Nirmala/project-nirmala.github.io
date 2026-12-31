pkgname=curl-bin
pkgver=0.1
pkgrel=70
pkgdesc="curl with BearSSL"
depends="nirmala-libc ca-certificates"
source="dist/curl-bin-0.1-r70.tar.gz"
sha256="956b02379f1e39b1f7f2702971c004886e4977a318ffd3702dded8954fa760be"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
