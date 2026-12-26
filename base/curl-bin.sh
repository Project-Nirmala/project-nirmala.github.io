pkgname=curl-bin
pkgver=0.9
pkgrel=49
pkgdesc="curl with BearSSL"
depends="nirmala-libc ca-certificates"
source="dist/curl-bin-0.9-r49.tar.gz"
sha256="ef7d9d382bf7024b98962442b2b8934b106a9838ef2ac6ddad5e6f442d94ffc4"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
