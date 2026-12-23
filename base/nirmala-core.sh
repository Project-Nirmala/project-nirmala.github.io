pkgname=nirmala-core
pkgver=0.9
pkgrel=43
pkgdesc="Nirmala system programs, init and login"
depends="nirmala-libc"
source="dist/nirmala-core-0.9-r43.tar.gz"
sha256="c65fc066f9ae56492cca3056cb9395f8b8f47a47c7f63569e7aa63d909c26728"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
