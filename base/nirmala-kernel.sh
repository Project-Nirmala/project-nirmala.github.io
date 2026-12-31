pkgname=nirmala-kernel
pkgver=0.1
pkgrel=67
pkgdesc="NirmalaSYS kernel image"
depends=""
source="dist/nirmala-kernel-0.1-r67.tar.gz"
sha256="e17b0d25cbb51cf56d79596eef162e54ea7901acf1dabd7d40296b5c3b933e29"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
