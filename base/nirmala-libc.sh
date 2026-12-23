pkgname=nirmala-libc
pkgver=0.9
pkgrel=43
pkgdesc="C library, dynamic linker, headers and startup files"
depends="nirmala-base"
source="dist/nirmala-libc-0.9-r43.tar.gz"
sha256="98fa4060a09bdcf899f43cb2de4c5f45664e6e009281c0710b5cb497e4946445"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
