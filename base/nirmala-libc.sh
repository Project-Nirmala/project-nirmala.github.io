pkgname=nirmala-libc
pkgver=0.9
pkgrel=51
pkgdesc="C library, dynamic linker, headers and startup files"
depends="nirmala-base"
source="dist/nirmala-libc-0.9-r51.tar.gz"
sha256="5de6935a8c112ae0c91e0eec8ba9999a98a8e22f7c279fa89e33f01aa59c9a1c"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
