pkgname=bsdtools-bin
pkgver=0.9
pkgrel=47
pkgdesc="OpenBSD userland tools, including netcat"
depends="nirmala-libc"
source="dist/bsdtools-bin-0.9-r47.tar.gz"
sha256="7d1432fdf005b0eca16645fe68841cae1d714b4012389ac1d31a65752c7b8a06"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
