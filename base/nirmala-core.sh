pkgname=nirmala-core
pkgver=0.1
pkgrel=73
pkgdesc="Nirmala system programs, init and login"
depends="nirmala-libc"
source="dist/nirmala-core-0.1-r73.tar.gz"
sha256="b768b870e570677f2b2006ce0160bcfe0c56e23f997a7bdf49a0e77a775c3510"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
