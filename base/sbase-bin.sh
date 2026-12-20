pkgname=sbase-bin
pkgver=0.9
pkgrel=35
pkgdesc="Portable Unix tools (sbase)"
depends="nirmala-libc"
source="dist/sbase-bin-0.9-r35.tar.gz"
sha256="5580b7938c1c723c7b9b66ea947fde80bf84885786b69cfbac6333459311e66a"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
