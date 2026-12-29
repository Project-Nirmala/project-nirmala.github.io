pkgname=nirmala-libc
pkgver=0.1
pkgrel=64
pkgdesc="C library, dynamic linker, headers and startup files"
depends="nirmala-base"
source="dist/nirmala-libc-0.1-r64.tar.gz"
sha256="c68ed23e86dcb1158ed633dae993674cb9bc9b5567269a50fe6572d61d3e5e93"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
