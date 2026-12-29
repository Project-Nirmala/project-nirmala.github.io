pkgname=bsdtools-bin
pkgver=0.1
pkgrel=63
pkgdesc="OpenBSD userland tools, including netcat"
depends="nirmala-libc"
source="dist/bsdtools-bin-0.1-r63.tar.gz"
sha256="8f7c79bb87b8a6b25a0d7f5d0b7cf5213f0fcdd1a2f31f608939504166224704"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
