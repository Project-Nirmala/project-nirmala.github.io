pkgname=nirmala-libc
pkgver=0.9
pkgrel=49
pkgdesc="C library, dynamic linker, headers and startup files"
depends="nirmala-base"
source="dist/nirmala-libc-0.9-r49.tar.gz"
sha256="10f6fc404343ea5d7efb923a70f00f712a92bf564cd9d106e8d3c91fd1d549a4"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
