pkgname=nirmala-libc
pkgver=0.9
pkgrel=36
pkgdesc="C library, dynamic linker, headers and startup files"
depends="nirmala-base"
source="dist/nirmala-libc-0.9-r36.tar.gz"
sha256="ffe3f23c3be43fe50419c12ba409f902b5e7ec2e5008d7c70aaddb28fe712da8"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
