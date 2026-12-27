pkgname=nirmala-core
pkgver=0.9
pkgrel=56
pkgdesc="Nirmala system programs, init and login"
depends="nirmala-libc"
source="dist/nirmala-core-0.9-r56.tar.gz"
sha256="4b03aa8546b8d6b9d9bc6fcdfa286999609e3ac15785a235ef985847ffdf516f"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
