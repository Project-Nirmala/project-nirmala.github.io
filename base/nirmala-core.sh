pkgname=nirmala-core
pkgver=0.9
pkgrel=35
pkgdesc="Nirmala system programs, init and login"
depends="nirmala-libc"
source="dist/nirmala-core-0.9-r35.tar.gz"
sha256="70c2b52225574750b7400589aa591734b9fdccf9a4f5b341447a2c21e2d283e5"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
