pkgname=curl-bin
pkgver=0.1
pkgrel=63
pkgdesc="curl with BearSSL"
depends="nirmala-libc ca-certificates"
source="dist/curl-bin-0.1-r63.tar.gz"
sha256="6b9388d6b5990ff4cad3834414a4230ae175d0f31f040451f4331b33cd755cec"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
