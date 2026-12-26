pkgname=bsdtools-bin
pkgver=0.9
pkgrel=51
pkgdesc="OpenBSD userland tools, including netcat"
depends="nirmala-libc"
source="dist/bsdtools-bin-0.9-r51.tar.gz"
sha256="2a6cdc61e5c46f183fa5b90b7b0f4b4f90d5e3c5eda78528cc38abb52ac8db21"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
