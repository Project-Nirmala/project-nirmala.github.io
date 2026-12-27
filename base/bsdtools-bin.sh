pkgname=bsdtools-bin
pkgver=0.9
pkgrel=56
pkgdesc="OpenBSD userland tools, including netcat"
depends="nirmala-libc"
source="dist/bsdtools-bin-0.9-r56.tar.gz"
sha256="4267bf91a4900b7df5dda94b5e0832e58f587a1d60dc33152c4f295fbb982fc1"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
