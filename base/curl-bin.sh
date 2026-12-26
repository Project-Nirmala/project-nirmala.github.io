pkgname=curl-bin
pkgver=0.9
pkgrel=49
pkgdesc="curl with BearSSL"
depends="nirmala-libc ca-certificates"
source="dist/curl-bin-0.9-r49.tar.gz"
sha256="c2544a7e703eaf8a6bc52f50a6ec9a9dae9a5d2a26ccccecd3918ca08401977d"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
