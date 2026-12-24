pkgname=curl-bin
pkgver=0.9
pkgrel=47
pkgdesc="curl with BearSSL"
depends="nirmala-libc ca-certificates"
source="dist/curl-bin-0.9-r47.tar.gz"
sha256="4c8f53985e8f613b26dc12fffa92a26158511604763aa3b544e8d341261dc1c0"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
