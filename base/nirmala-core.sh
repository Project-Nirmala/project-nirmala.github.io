pkgname=nirmala-core
pkgver=0.9
pkgrel=49
pkgdesc="Nirmala system programs, init and login"
depends="nirmala-libc"
source="dist/nirmala-core-0.9-r49.tar.gz"
sha256="5f89242380f47ffc94431241f72b48bb2321f62e8e91285815cea6d44bfdb90a"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
