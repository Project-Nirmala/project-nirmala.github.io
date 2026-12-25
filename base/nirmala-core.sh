pkgname=nirmala-core
pkgver=0.9
pkgrel=49
pkgdesc="Nirmala system programs, init and login"
depends="nirmala-libc"
source="dist/nirmala-core-0.9-r49.tar.gz"
sha256="bb9b0bd114bd1ac1d4496b2f61852915aeef83423638f6bcc437a00d61003dd6"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
