pkgname=nirmala-core
pkgver=0.9
pkgrel=44
pkgdesc="Nirmala system programs, init and login"
depends="nirmala-libc"
source="dist/nirmala-core-0.9-r44.tar.gz"
sha256="c09f10d52246dc31495d94a8a179d2d35e73c64b11b7d0f4f3c472daea7dedd5"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
