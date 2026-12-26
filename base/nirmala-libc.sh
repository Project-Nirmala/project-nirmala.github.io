pkgname=nirmala-libc
pkgver=0.9
pkgrel=51
pkgdesc="C library, dynamic linker, headers and startup files"
depends="nirmala-base"
source="dist/nirmala-libc-0.9-r51.tar.gz"
sha256="cfad57ffb880953a74d4f6ca3ae85877c81b695bf2706018df5750e6a9aaf6c5"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
