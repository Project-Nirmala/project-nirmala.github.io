pkgname=awk-bin
pkgver=0.1
pkgrel=67
pkgdesc="The awk language"
depends="nirmala-libc"
source="dist/awk-bin-0.1-r67.tar.gz"
sha256="27603d53589c7ac35852e21361932954cdafaa267c67e2a5f1e30c315aa048c4"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
