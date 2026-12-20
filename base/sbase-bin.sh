pkgname=sbase-bin
pkgver=0.9
pkgrel=36
pkgdesc="Portable Unix tools (sbase)"
depends="nirmala-libc"
source="dist/sbase-bin-0.9-r36.tar.gz"
sha256="0e5fe227daff65d4f199e1eec841aa6ae436df755e8ac549568e7638da9aa762"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
