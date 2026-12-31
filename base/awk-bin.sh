pkgname=awk-bin
pkgver=0.1
pkgrel=68
pkgdesc="The awk language"
depends="nirmala-libc"
source="dist/awk-bin-0.1-r68.tar.gz"
sha256="7bb6f3d81ec2d464efe6e92c91c2f86ab3ea62c2605b375e626fd57a312bd083"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
