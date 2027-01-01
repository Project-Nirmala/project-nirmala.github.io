pkgname=curl-bin
pkgver=0.1
pkgrel=73
pkgdesc="curl with BearSSL"
depends="nirmala-libc ca-certificates"
source="dist/curl-bin-0.1-r73.tar.gz"
sha256="ab27aa26b9bccbd90eb1521e796ae3eec2ae564f1bbd49cb9d765685fcdf85de"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
