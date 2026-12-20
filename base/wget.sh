pkgname=wget
pkgver=0.9
pkgrel=36
pkgdesc="HTTP/HTTPS downloader"
depends="nirmala-libc ca-certificates"
source="dist/wget-0.9-r36.tar.gz"
sha256="30060694ccb270a9c90a25612f2f5cb25f7e0c276f4910dbf0834f32dd7901a5"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
