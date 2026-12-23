pkgname=nirmala-libc
pkgver=0.9
pkgrel=43
pkgdesc="C library, dynamic linker, headers and startup files"
depends="nirmala-base"
source="dist/nirmala-libc-0.9-r43.tar.gz"
sha256="3fab131ca7d395ef5645ef1def720f32b8cfb68a0de57e4b08b5b24948e2c632"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
