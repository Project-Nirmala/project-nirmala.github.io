pkgname=curl-bin
pkgver=0.9
pkgrel=44
pkgdesc="curl with BearSSL"
depends="nirmala-libc ca-certificates"
source="dist/curl-bin-0.9-r44.tar.gz"
sha256="18c189a54858f296bb605c0af2f93cc5d1f906338d352e73e5ba4631bd24cd19"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
