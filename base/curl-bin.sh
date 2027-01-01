pkgname=curl-bin
pkgver=0.1
pkgrel=72
pkgdesc="curl with BearSSL"
depends="nirmala-libc ca-certificates"
source="dist/curl-bin-0.1-r72.tar.gz"
sha256="47ca41a2b32fbd1d7e5145ddc5199e712c6333278b2f05e59d66d89d77e3509c"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
