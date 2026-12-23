pkgname=nirmala-core
pkgver=0.9
pkgrel=44
pkgdesc="Nirmala system programs, init and login"
depends="nirmala-libc"
source="dist/nirmala-core-0.9-r44.tar.gz"
sha256="cccc783152b2cc96a3e3341fbe5afa6a03e411bbe769e2cc48b0a51dd940df99"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
