pkgname=bsdtools-bin
pkgver=0.9
pkgrel=52
pkgdesc="OpenBSD userland tools, including netcat"
depends="nirmala-libc"
source="dist/bsdtools-bin-0.9-r52.tar.gz"
sha256="7f1ebf6d0ad92c0d4726bb13d64a4beffc21c3435129402e20d465ca044a4bee"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
