pkgname=curl-bin
pkgver=0.1
pkgrel=67
pkgdesc="curl with BearSSL"
depends="nirmala-libc ca-certificates"
source="dist/curl-bin-0.1-r67.tar.gz"
sha256="57f0d3464b09b37e2d897bf6899f6123487836ebf70a587ad756d6e207a12eec"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
