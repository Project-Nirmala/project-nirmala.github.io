pkgname=awk-bin
pkgver=0.9
pkgrel=61
pkgdesc="The awk language"
depends="nirmala-libc"
source="dist/awk-bin-0.9-r61.tar.gz"
sha256="91b1563a2fb347d68254bcb80024c0abfa8638581869e798ceab4fd48de51e53"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
