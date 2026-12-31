pkgname=nirmala-libc
pkgver=0.1
pkgrel=67
pkgdesc="C library, dynamic linker, headers and startup files"
depends="nirmala-base"
source="dist/nirmala-libc-0.1-r67.tar.gz"
sha256="497bd644bb7400b756f65ca3dfcee91c44d894b18f07cf521d8edbdfc99b9e07"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
