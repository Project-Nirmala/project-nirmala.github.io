pkgname=curl-bin
pkgver=0.9
pkgrel=52
pkgdesc="curl with BearSSL"
depends="nirmala-libc ca-certificates"
source="dist/curl-bin-0.9-r52.tar.gz"
sha256="0c3f2d823b66d68ab34da6655aa82879fb1dc54bce038f25070a83fbb8cccc86"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
