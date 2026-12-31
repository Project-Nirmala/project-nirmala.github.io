pkgname=awk-bin
pkgver=0.1
pkgrel=72
pkgdesc="The awk language"
depends="nirmala-libc"
source="dist/awk-bin-0.1-r72.tar.gz"
sha256="021e9c8497518a3b9d9eff89dfdbc60621b1c939a1666598d24352595274750b"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
