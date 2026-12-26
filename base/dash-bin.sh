pkgname=dash-bin
pkgver=0.9
pkgrel=49
pkgdesc="The dash shell"
depends="nirmala-libc"
source="dist/dash-bin-0.9-r49.tar.gz"
sha256="076e483e9ac74dc151e2efe5ee97fe74d1f8bf61604850546a4707c5fc669330"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
