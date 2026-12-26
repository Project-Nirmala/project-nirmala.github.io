pkgname=nirmala-libc
pkgver=0.9
pkgrel=49
pkgdesc="C library, dynamic linker, headers and startup files"
depends="nirmala-base"
source="dist/nirmala-libc-0.9-r49.tar.gz"
sha256="8b2e7111ab98071ae95a1f5eb145c1b0fbb624eb73841ca5160c63ba836542ef"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
