pkgname=bsdtools-bin
pkgver=0.9
pkgrel=44
pkgdesc="diff, patch and other BSD tools"
depends="nirmala-libc"
source="dist/bsdtools-bin-0.9-r44.tar.gz"
sha256="f0e5de21b579ada6c60c1c098f2410d0c10c17a0dc7974e51088995f14eedb70"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
