pkgname=curl-bin
pkgver=0.9
pkgrel=43
pkgdesc="curl with BearSSL"
depends="nirmala-libc ca-certificates"
source="dist/curl-bin-0.9-r43.tar.gz"
sha256="f26400021231a19edbe5c19fa677274e1a76c47a2c7aded4c2c51982af11ca95"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
