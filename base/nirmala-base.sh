pkgname=nirmala-base
pkgver=0.1
pkgrel=71
pkgdesc="Base directories, configuration and documentation"
depends=""
source="dist/nirmala-base-0.1-r71.tar.gz"
sha256="22d1a88291d13024e5d7d672ba4721d5adc58e0acbd9ea89ee547e3e90c64f62"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
