pkgname=curl-bin
pkgver=0.9
pkgrel=51
pkgdesc="curl with BearSSL"
depends="nirmala-libc ca-certificates"
source="dist/curl-bin-0.9-r51.tar.gz"
sha256="d6fe76a1d918b85553145adb247db94285e8d49400689f8a32c3645ce409d748"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
