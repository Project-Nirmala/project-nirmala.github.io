pkgname=curl-bin
pkgver=0.1
pkgrel=69
pkgdesc="curl with BearSSL"
depends="nirmala-libc ca-certificates"
source="dist/curl-bin-0.1-r69.tar.gz"
sha256="1e9b838221e2e890385e45e85194899eec6221423f25874353dfbb42e9f35392"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
