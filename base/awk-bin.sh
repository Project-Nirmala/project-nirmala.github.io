pkgname=awk-bin
pkgver=0.9
pkgrel=34
pkgdesc="The awk language"
depends="nirmala-libc"
source="dist/awk-bin-0.9-r34.tar.gz"
sha256="cb37449cd3862eeee3f52e3d705b730fa5a03d3c56908526bfece8151575e94b"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
