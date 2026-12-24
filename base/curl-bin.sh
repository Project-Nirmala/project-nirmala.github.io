pkgname=curl-bin
pkgver=0.9
pkgrel=1
pkgdesc="curl with BearSSL"
depends="nirmala-libc ca-certificates"
source="dist/curl-bin-0.9-r1.tar.gz"
sha256="82b1af1821824b3ae2400422013bbba13bd6584dc480593b157b0e987edc121d"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
