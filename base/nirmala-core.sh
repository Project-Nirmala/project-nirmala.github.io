pkgname=nirmala-core
pkgver=0.9
pkgrel=34
pkgdesc="Nirmala system programs, init and login"
depends="nirmala-libc"
source="dist/nirmala-core-0.9-r34.tar.gz"
sha256="3685c3b2e3de9b17fc5622e8d2090fd4454c8428130b3a05e75b408f6bf5d63c"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
