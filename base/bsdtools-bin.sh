pkgname=bsdtools-bin
pkgver=0.1
pkgrel=69
pkgdesc="OpenBSD userland tools, including netcat"
depends="nirmala-libc"
source="dist/bsdtools-bin-0.1-r69.tar.gz"
sha256="fe9c0219946e8db7c79d7284944e83d511b3523e1b3d4e6bebacea1f282c0638"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
