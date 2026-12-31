pkgname=nirmala-libc
pkgver=0.1
pkgrel=71
pkgdesc="C library, dynamic linker, headers and startup files"
depends="nirmala-base"
source="dist/nirmala-libc-0.1-r71.tar.gz"
sha256="353fba572e5f0670d2ad1e983f704d2d36dfaadf9fe8fc16e6b04641177c9c22"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
