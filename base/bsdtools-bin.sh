pkgname=bsdtools-bin
pkgver=0.9
pkgrel=36
pkgdesc="diff, patch and other BSD tools"
depends="nirmala-libc"
source="dist/bsdtools-bin-0.9-r36.tar.gz"
sha256="808bb709e589aa3265204361a1f82d59afffcdb81e8f4929bbf3d8b8644d7a9a"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
