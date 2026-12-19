pkgname=nirmala-core
pkgver=0.9
pkgrel=35
pkgdesc="Nirmala system programs, init and login"
depends="nirmala-libc"
source="dist/nirmala-core-0.9-r35.tar.gz"
sha256="ba93bab27b48b9e471d46cbbe75915bb0b765b3cf24b94e005eb71e5fe4e9e0d"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
