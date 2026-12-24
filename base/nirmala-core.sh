pkgname=nirmala-core
pkgver=0.9
pkgrel=47
pkgdesc="Nirmala system programs, init and login"
depends="nirmala-libc"
source="dist/nirmala-core-0.9-r47.tar.gz"
sha256="3f82f34cdc9a2e47eb6dcd51ac9d31ed638ff68de5c03f99e7cae6bf7185c678"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
