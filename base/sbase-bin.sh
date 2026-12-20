pkgname=sbase-bin
pkgver=0.9
pkgrel=36
pkgdesc="Portable Unix tools (sbase)"
depends="nirmala-libc"
source="dist/sbase-bin-0.9-r36.tar.gz"
sha256="eb97e1b83453310229059743d07097f82500bd29d228f95930a501134c8e94de"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
