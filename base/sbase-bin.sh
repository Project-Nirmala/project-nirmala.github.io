pkgname=sbase-bin
pkgver=0.9
pkgrel=1
pkgdesc="Portable Unix tools (sbase)"
depends="nirmala-libc"
source="dist/sbase-bin-0.9-r1.tar.gz"
sha256="a5e3454f3ebd528aa92d3af50423ee0d94128ab7439d069d09ce54f3ea541a6b"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
