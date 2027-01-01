pkgname=nirmala-libc
pkgver=0.1
pkgrel=72
pkgdesc="C library, dynamic linker, headers and startup files"
depends="nirmala-base"
source="dist/nirmala-libc-0.1-r72.tar.gz"
sha256="77f8b501678e018685f04ddbcf9e1ae6958c48f0f3109d169f3b11502bfbfa34"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
