pkgname=bsdtools-bin
pkgver=0.1
pkgrel=67
pkgdesc="OpenBSD userland tools, including netcat"
depends="nirmala-libc"
source="dist/bsdtools-bin-0.1-r67.tar.gz"
sha256="14ea69985861783032268a5587f3a416a70e1d36c77b85070c605e12efcebdad"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
