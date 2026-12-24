pkgname=curl-bin
pkgver=0.9
pkgrel=1
pkgdesc="curl with BearSSL"
depends="nirmala-libc ca-certificates"
source="dist/curl-bin-0.9-r1.tar.gz"
sha256="7f69562d7a31b14b8441c805d052a2ac4b4df993fb24219daf58613228421418"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
