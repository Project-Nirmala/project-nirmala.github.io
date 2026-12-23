pkgname=nirmala-libc
pkgver=0.9
pkgrel=43
pkgdesc="C library, dynamic linker, headers and startup files"
depends="nirmala-base"
source="dist/nirmala-libc-0.9-r43.tar.gz"
sha256="ffbfa986fafee2954e70964bab6e781ecf0c83c76f523cf5e048094fdfc31528"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
