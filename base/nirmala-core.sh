pkgname=nirmala-core
pkgver=0.9
pkgrel=44
pkgdesc="Nirmala system programs, init and login"
depends="nirmala-libc"
source="dist/nirmala-core-0.9-r44.tar.gz"
sha256="b4b65a58e089b84acefdd721787cfde1bbaf0c987ad8e48cebc3c7ec20a56ad8"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
