pkgname=nirmala-core
pkgver=0.1
pkgrel=62
pkgdesc="Nirmala system programs, init and login"
depends="nirmala-libc"
source="dist/nirmala-core-0.1-r62.tar.gz"
sha256="683aea97f87e1def5b630aca06d3f3d5c0311f6c42d7c2371d8ab383208cc8c8"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
