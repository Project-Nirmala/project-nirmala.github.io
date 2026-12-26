pkgname=nirmala-core
pkgver=0.9
pkgrel=49
pkgdesc="Nirmala system programs, init and login"
depends="nirmala-libc"
source="dist/nirmala-core-0.9-r49.tar.gz"
sha256="5ebba4d9e14dbf58dde78da5a413929dfe73c93b0fdbb41d6474047c23967471"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
