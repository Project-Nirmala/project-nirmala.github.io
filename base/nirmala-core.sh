pkgname=nirmala-core
pkgver=0.9
pkgrel=51
pkgdesc="Nirmala system programs, init and login"
depends="nirmala-libc"
source="dist/nirmala-core-0.9-r51.tar.gz"
sha256="dcfae3b7d4abc529370fd1d8320c8f6d1dee2b166997b3f6f9e371f31fa4a427"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
