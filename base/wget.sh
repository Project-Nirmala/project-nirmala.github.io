pkgname=wget
pkgver=0.9
pkgrel=36
pkgdesc="HTTP/HTTPS downloader"
depends="nirmala-libc ca-certificates"
source="dist/wget-0.9-r36.tar.gz"
sha256="b878cf986f16b49378a3bca149324fb0df9f39e17620fab3277fbb047a42c275"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
