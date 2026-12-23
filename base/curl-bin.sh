pkgname=curl-bin
pkgver=0.9
pkgrel=43
pkgdesc="curl with BearSSL"
depends="nirmala-libc ca-certificates"
source="dist/curl-bin-0.9-r43.tar.gz"
sha256="f3a7db2ae419eb438f5432acd9063955e69e2960097e1c2ef849bdbe4e2e74e6"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
