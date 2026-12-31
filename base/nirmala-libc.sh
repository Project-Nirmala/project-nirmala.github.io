pkgname=nirmala-libc
pkgver=0.1
pkgrel=70
pkgdesc="C library, dynamic linker, headers and startup files"
depends="nirmala-base"
source="dist/nirmala-libc-0.1-r70.tar.gz"
sha256="a1ddf60ed2cd1ef126b04b706a4415a1260900b8eaffae0c3f8418dac9d5077f"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
