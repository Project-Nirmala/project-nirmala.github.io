pkgname=nirmala-core
pkgver=0.9
pkgrel=43
pkgdesc="Nirmala system programs, init and login"
depends="nirmala-libc"
source="dist/nirmala-core-0.9-r43.tar.gz"
sha256="9ff30510d29e3012609f39bcf448a53ff41e9623de7586eccda677e133a38ba4"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
