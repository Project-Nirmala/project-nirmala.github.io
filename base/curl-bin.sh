pkgname=curl-bin
pkgver=0.9
pkgrel=49
pkgdesc="curl with BearSSL"
depends="nirmala-libc ca-certificates"
source="dist/curl-bin-0.9-r49.tar.gz"
sha256="68ff910c33f1152cf317d216f4e827f5b0197d48b09691ca5355d4de7187ea3d"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
