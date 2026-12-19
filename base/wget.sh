pkgname=wget
pkgver=0.9
pkgrel=34
pkgdesc="HTTP/HTTPS downloader"
depends="nirmala-libc ca-certificates"
source="dist/wget-0.9-r34.tar.gz"
sha256="f9d9f58be2a7918a02fa60f9c3508cf9e7be96b9bbc15e3e9434ab419bd7f1e6"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
