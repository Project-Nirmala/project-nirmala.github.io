pkgname=curl-bin
pkgver=0.1
pkgrel=63
pkgdesc="curl with BearSSL"
depends="nirmala-libc ca-certificates"
source="dist/curl-bin-0.1-r63.tar.gz"
sha256="e6c97468f2bd30c8a1cd6a58149a890d6fa66c3859768238751a59a6568b8f9b"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
