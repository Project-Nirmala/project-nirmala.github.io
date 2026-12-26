pkgname=bsdtools-bin
pkgver=0.9
pkgrel=51
pkgdesc="OpenBSD userland tools, including netcat"
depends="nirmala-libc"
source="dist/bsdtools-bin-0.9-r51.tar.gz"
sha256="d77a24d600ba0e2e46e7409930e3317d9584351d1ba41770c950f17546c50b70"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
