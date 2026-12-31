pkgname=nirmala-core
pkgver=0.1
pkgrel=72
pkgdesc="Nirmala system programs, init and login"
depends="nirmala-libc"
source="dist/nirmala-core-0.1-r72.tar.gz"
sha256="d514cf544009f89ae9b334d132d310a100aadf5a43cb13d92d4f3e29db91d7db"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
