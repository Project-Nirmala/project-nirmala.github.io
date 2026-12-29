pkgname=nirmala-core
pkgver=0.1
pkgrel=63
pkgdesc="Nirmala system programs, init and login"
depends="nirmala-libc"
source="dist/nirmala-core-0.1-r63.tar.gz"
sha256="e4516b72d5096ad9ff26399446a1ad825190851ad6af51425db4be4647189040"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
