pkgname=nirmala-kernel
pkgver=0.9
pkgrel=51
pkgdesc="NirmalaSYS kernel image"
depends=""
source="dist/nirmala-kernel-0.9-r51.tar.gz"
sha256="b81cd93dbe0e3b58c1be9bebfe45bc56ba7c0fa8242f6bb08f6555857f0c3e22"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
