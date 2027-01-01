pkgname=nirmala-core
pkgver=0.1
pkgrel=72
pkgdesc="Nirmala system programs, init and login"
depends="nirmala-libc"
source="dist/nirmala-core-0.1-r72.tar.gz"
sha256="569b25d363172981e556071127b3edfdcbe1422e87d1c596c238b8b2c1c66b8f"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
