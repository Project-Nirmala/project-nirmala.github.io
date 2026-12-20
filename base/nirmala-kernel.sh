pkgname=nirmala-kernel
pkgver=0.9
pkgrel=36
pkgdesc="NirmalaSYS kernel image"
depends=""
source="dist/nirmala-kernel-0.9-r36.tar.gz"
sha256="b48df73a1bcc73287e355b67cfb03856dad4d673e1399467fc2fd84484e8dc54"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
