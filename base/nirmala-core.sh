pkgname=nirmala-core
pkgver=0.9
pkgrel=43
pkgdesc="Nirmala system programs, init and login"
depends="nirmala-libc"
source="dist/nirmala-core-0.9-r43.tar.gz"
sha256="2a8d4e2796809ef4e4c02f834ba2307a3da2919487ab7b0c59f0f5539d172437"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
