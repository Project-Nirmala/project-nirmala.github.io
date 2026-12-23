pkgname=curl-bin
pkgver=0.9
pkgrel=44
pkgdesc="curl with BearSSL"
depends="nirmala-libc ca-certificates"
source="dist/curl-bin-0.9-r44.tar.gz"
sha256="b33f9f9dff9f92a38ce226bc2199495c56b624616aa88c4fc3b127265da23db5"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
