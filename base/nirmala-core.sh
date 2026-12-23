pkgname=nirmala-core
pkgver=0.9
pkgrel=43
pkgdesc="Nirmala system programs, init and login"
depends="nirmala-libc"
source="dist/nirmala-core-0.9-r43.tar.gz"
sha256="8d1d0ec95ba5f0f7e8841328000ccc1cc7565849c7897086e6bf44644c3881f7"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
