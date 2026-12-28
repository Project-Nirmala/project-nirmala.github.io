pkgname=curl-bin
pkgver=0.1
pkgrel=62
pkgdesc="curl with BearSSL"
depends="nirmala-libc ca-certificates"
source="dist/curl-bin-0.1-r62.tar.gz"
sha256="95b6d7c4e60718536a599ae61a352c7aafd0370f7ae2e2cca8d54f44b8751cdd"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
