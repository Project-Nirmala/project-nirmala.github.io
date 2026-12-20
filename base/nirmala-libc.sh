pkgname=nirmala-libc
pkgver=0.9
pkgrel=35
pkgdesc="C library, dynamic linker, headers and startup files"
depends="nirmala-base"
source="dist/nirmala-libc-0.9-r35.tar.gz"
sha256="5c67b0da947a305f95cf8d8acdfefe181c5801ab8b6e2f0a568665bbc97152f5"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
