pkgname=nirmala-libc
pkgver=0.9
pkgrel=44
pkgdesc="C library, dynamic linker, headers and startup files"
depends="nirmala-base"
source="dist/nirmala-libc-0.9-r44.tar.gz"
sha256="a4be8cc181a61411c7a5d2b91abdfca931afeffd2c5c26fe8950c31f072ebd85"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
