pkgname=nirmala-core
pkgver=0.1
pkgrel=62
pkgdesc="Nirmala system programs, init and login"
depends="nirmala-libc"
source="dist/nirmala-core-0.1-r62.tar.gz"
sha256="c6cb4942995fe4ebc945f14db6c7158e29ded4c5f8b84cc85fe5d91cfa36ab41"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
