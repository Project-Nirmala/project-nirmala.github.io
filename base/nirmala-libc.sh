pkgname=nirmala-libc
pkgver=0.9
pkgrel=33
pkgdesc="C library, dynamic linker, headers and startup files"
depends="nirmala-base"
source="dist/nirmala-libc-0.9-r33.tar.gz"
sha256="5f9fb843df0ca3dae993c127c845e83a618ce677a010824cf5a5d4d23206bc2c"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
