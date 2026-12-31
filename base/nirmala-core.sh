pkgname=nirmala-core
pkgver=0.1
pkgrel=68
pkgdesc="Nirmala system programs, init and login"
depends="nirmala-libc"
source="dist/nirmala-core-0.1-r68.tar.gz"
sha256="bde9e41e2ef5144e7b091d54b3ffc525d9088604a853020ece2283895256d36a"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
