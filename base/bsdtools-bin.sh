pkgname=bsdtools-bin
pkgver=0.1
pkgrel=63
pkgdesc="OpenBSD userland tools, including netcat"
depends="nirmala-libc"
source="dist/bsdtools-bin-0.1-r63.tar.gz"
sha256="ed13935ffaf8f9637339bc671388b5c81b4dce4faaf2c7e9147c11b46cd539fa"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
