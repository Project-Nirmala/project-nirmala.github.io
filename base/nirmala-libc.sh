pkgname=nirmala-libc
pkgver=0.9
pkgrel=34
pkgdesc="C library, dynamic linker, headers and startup files"
depends="nirmala-base"
source="dist/nirmala-libc-0.9-r34.tar.gz"
sha256="593b6b4a8b9883b2c922fced7400fb98ce6c4c1871196724f4c4d9e460c16807"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
