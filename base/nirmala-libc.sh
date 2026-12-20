pkgname=nirmala-libc
pkgver=0.9
pkgrel=36
pkgdesc="C library, dynamic linker, headers and startup files"
depends="nirmala-base"
source="dist/nirmala-libc-0.9-r36.tar.gz"
sha256="3a41f5dda584792c3480fdc8c1689b24b4c1d1fd14127b21fa0d9ec2d9959930"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
