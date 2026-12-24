pkgname=nirmala-core
pkgver=0.9
pkgrel=1
pkgdesc="Nirmala system programs, init and login"
depends="nirmala-libc"
source="dist/nirmala-core-0.9-r1.tar.gz"
sha256="2dbce610c0ed9168002e3f6f6d923a6f7c5d344ab0e2c503750e2ed317edca4f"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
