pkgname=nirmala-core
pkgver=0.9
pkgrel=47
pkgdesc="Nirmala system programs, init and login"
depends="nirmala-libc"
source="dist/nirmala-core-0.9-r47.tar.gz"
sha256="48e4f453eeff07dff266116f667bc3ceffff1a11def24ab3a4a13f395296c23a"

package() {
    tar -c -C "$srcdir/payload" -f - . | tar -x -C "$pkgdir" -f - 2>/dev/null
}
