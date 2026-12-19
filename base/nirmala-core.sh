pkgname=nirmala-core
pkgver=0.9
pkgrel=34
pkgdesc="Nirmala system programs, init and login"
depends="nirmala-libc"
source="dist/nirmala-core-0.9-r34.tar.gz"
sha256="904031f6d847ccdccf51be8fe930238725dbc28a6fc21c195a2317078ddbf9fa"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
