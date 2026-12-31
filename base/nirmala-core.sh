pkgname=nirmala-core
pkgver=0.1
pkgrel=69
pkgdesc="Nirmala system programs, init and login"
depends="nirmala-libc"
source="dist/nirmala-core-0.1-r69.tar.gz"
sha256="a56184aad5d0487f8996588d60d5f0c0239aea69c836098a1de9882f0674eca4"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -p -C "$pkgdir" -f - 2>/dev/null
}
