pkgname=curl-bin
pkgver=0.9
pkgrel=47
pkgdesc="curl with BearSSL"
depends="nirmala-libc ca-certificates"
source="dist/curl-bin-0.9-r47.tar.gz"
sha256="ca06535d6e605347f04c1664b20937ab9f313ae128b567fedad2561ad3e76ec5"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
