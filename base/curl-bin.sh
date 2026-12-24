pkgname=curl-bin
pkgver=0.9
pkgrel=47
pkgdesc="curl with BearSSL"
depends="nirmala-libc ca-certificates"
source="dist/curl-bin-0.9-r47.tar.gz"
sha256="3b28f680e79ad9d4065f7eb1cef83ae0d2e5ddc431f9a755101f23d42faa9a5e"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
